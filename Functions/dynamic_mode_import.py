import os

#you can do imported_main_mode_files["TestMode"].run_testmode() to run an inmported function for example
def import_modes():
    imported_main_mode_files = {}
    imported_modes_infos = {}

    modes_dir='Modes'
    modelist = [ item for item in os.listdir(modes_dir) if os.path.isdir(os.path.join(modes_dir, item)) ]
    #print(modelist)

    imported_modes = {}
    for mode in modelist:
        mode_info= mode + "_info"
        import_mode = f'Modes.{mode}.{mode_info}'
        imported_modes_infos[mode_info] = __import__(import_mode, fromlist=[mode_info])

    for mode in modelist:
        main_file_name = imported_modes_infos[mode + "_info"].main_file_name
        import_mode = f'Modes.{mode}.{main_file_name}'
        imported_main_mode_files[mode] = __import__(import_mode, fromlist=[main_file_name])
    

    return imported_modes_infos, imported_main_mode_files
#when using the function use 
#imported_modes_infos, imported_main_mode_files = import_modes()
if __name__ == "__main__":
    imported_modes_infos, imported_main_mode_files = import_modes()