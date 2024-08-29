#! /usr/bin/python3

import os
import subprocess
import argparse

options = argparse.ArgumentParser()
options.add_argument("--clean", action="store_true")

args = options.parse_args()

for f in sorted(os.scandir("."), key=lambda e: e.name):
    if f.is_dir() and os.path.isfile(os.path.join(f, "generate.sh")) and not f.name == "random":
        print(f"Generating problems for {f.name}...")
        subprocess.run(["bash", "generate.sh"], cwd=f)
        pass