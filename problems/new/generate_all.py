#! /usr/bin/python3

import os
import subprocess
import argparse
import glob
import shutil

class color:
   PURPLE = '\033[95m'
   CYAN = '\033[96m'
   DARKCYAN = '\033[36m'
   BLUE = '\033[94m'
   GREEN = '\033[92m'
   YELLOW = '\033[93m'
   RED = '\033[91m'
   BOLD = '\033[1m'
   UNDERLINE = '\033[4m'
   END = '\033[0m'

options = argparse.ArgumentParser()
options.add_argument("--clean", action="store_true")

args = options.parse_args()

for f in sorted(os.scandir("."), key=lambda e: e.name):
    if f.is_dir():
        if f.name == "random":
            continue # FIXME disabled until compilation is fixed
        
        if not os.path.isfile(os.path.join(f, "generate.py")):
            continue
        
        if args.clean:
            print(f"{color.BOLD}{color.BLUE}Cleaning generate PDDL files for {f.name}...{color.END}")
            
            for file in glob.glob(os.path.join(f, "p*.pddl")):
                os.remove(file)
        else:
            print(f"{color.BOLD}{color.BLUE}Generating problems for {f.name}...{color.END}")
            subprocess.run(["python", "generate.py"], cwd=f)