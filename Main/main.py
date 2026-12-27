#import Functions.dynamic_mode_import
import Functions.ui
import Functions.gpio_buttons
import Functions.oled_display
import Functions.dynamic_mode_import
import Main.config as config
import Functions.oled_display as oled_display
import adafruit_ssd1306
import board
import busio
import time

Running = True

font = config.font
#oled display shi
WIDTH = 128
HEIGHT = 64






i2c = busio.I2C(board.SCL, board.SDA)
oled = adafruit_ssd1306.SSD1306_I2C(WIDTH, HEIGHT, i2c)
oled.fill(0)
oled.show()

import_modes_infos, imported_main_mode_files = Functions.dynamic_mode_import.import_modes()
modelist=Functions.ui.make_mode_list()

Functions.ui.boot_screen(oled)
time.sleep(3)


while Running:
    Functions.ui.list_modes(oled,font,modelist)
    if Functions.gpio_buttons.button1(): #list up
    
        m0=modelist[1]
        m1=modelist[0]
        modelist[0]=m0
        modelist[1]=m1

        Functions.oled_display.clear()
        Functions.ui.list_modes(oled,font,modelist)
        time.sleep(0.5)
    elif Functions.gpio_buttons.button2(): #list down
        m0=modelist[0]
        m1=modelist[1]
        modelist[0]=m1
        modelist[1]=m0

        Functions.oled_display.clear()
        Functions.ui.list_modes(oled,font,modelist)
        time.sleep(0.5)
    elif Functions.gpio_buttons.button3(): #run mode
        mode_name=modelist[0]
        function_name=import_modes_infos[f'{mode_name}_info'].start
        getattr(imported_main_mode_files[mode_name], function_name)()
        time.sleep(0.5)
    elif Functions.gpio_buttons.button4(): #mode config
        mode_name=modelist[0]
        mode_options=import_modes_infos[f'{mode_name}_info'].options
        Functions.ui.list_modes(oled,font,mode_options)
        selecting_options=True
        while selecting_options:
            if Functions.gpio_buttons.button1(): #list up
                m0=list(mode_options.keys())[1]
                m1=list(mode_options.keys())[0]
                mode_options[list(mode_options.keys())[0]]=mode_options[m0]
                mode_options[list(mode_options.keys())[1]]=mode_options[m1]

                print(mode_options) #debug

                Functions.oled_display.clear()
                Functions.ui.list_modes(oled,font,mode_options)
                time.sleep(0.5)

            elif Functions.gpio_buttons.button2(): #list down
                m0=list(mode_options.keys())[0]
                m1=list(mode_options.keys())[1]
                mode_options[list(mode_options.keys())[0]]=mode_options[m1]
                mode_options[list(mode_options.keys())[1]]=mode_options[m0]

                Functions.oled_display.clear()
                Functions.ui.list_modes(oled,font,mode_options)
                time.sleep(0.5)

            elif Functions.gpio_buttons.button5(): #exit config
                selecting_options=False
