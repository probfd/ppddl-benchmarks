#! /usr/bin/python3

import os
import subprocess

for f in sorted(os.scandir("."), key=lambda e: e.name):
    if f.is_dir() and os.path.isfile(os.path.join(f, "Makefile")):
        print(f"Building {f.name}...")
        subprocess.run(["make"], cwd=f)