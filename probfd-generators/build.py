#! /usr/bin/python3

import os
import subprocess
import argparse

options = argparse.ArgumentParser()
options.add_argument("--clean", action="store_true")

args = options.parse_args()

for f in sorted(os.scandir("."), key=lambda e: e.name):
    if f.is_dir() and os.path.isfile(os.path.join(f, "Makefile")):
        if args.clean:
            print(f"Cleaning build files for {f.name}...")
            subprocess.run(["make", "clean"], cwd=f)
            pass
        else:
            print(f"Building {f.name}...")
            subprocess.run(["make"], cwd=f)