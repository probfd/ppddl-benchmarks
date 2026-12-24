#! /usr/bin/python3

import os
import subprocess
import argparse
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
        if os.path.isfile(os.path.join(f, "CMakeLists.txt")):
            if args.clean:
                build_dir = os.path.join(os.path.abspath(f), "build")
                if not os.path.exists(build_dir) or not os.path.isdir(build_dir):
                    print(f"{color.BOLD}{color.BLUE}No build files found for {f.name}.{color.END}")
                    continue
                print(f"{color.BOLD}{color.BLUE}Cleaning build files for {f.name}...{color.END}")
                subprocess.run(["cmake", "--build", "build", "--config", "release", "-t", "clean"], cwd=f)
                shutil.rmtree(os.path.join(os.path.abspath(f), "build"))
            else:
                print(f"{color.BOLD}{color.BLUE}Building {f.name}...{color.END}")
                subprocess.run(["cmake", "-S", ".", "-B", "build", "-G", "Ninja Multi-Config", f"-DCMAKE_RUNTIME_OUTPUT_DIRECTORY_RELEASE={os.path.abspath(f)}"], cwd=f)
                subprocess.run(["cmake", "--build", "build", "--config", "Release"], cwd=f)