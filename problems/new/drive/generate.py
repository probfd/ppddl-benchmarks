#! /usr/bin/python3

import os
import subprocess
import glob
import shutil

PATH="../../../probfd-generators/drive"

DIR = os.path.dirname(os.path.realpath(__file__))

def make_drv(problem, x, y, s):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(os.path.join(DIR, problem_filename), "w") as file:
        call_args = [
            os.path.join(PATH, "drive"),
            "-x", str(x),
            "-y", str(y),
            "-s", str(s)]
        subprocess.call(call_args, stdout=file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

#shutil.copyfile(os.path.join(PATH, "domain.pddl"), os.path.join(DIR, "domain.pddl"))

#cmd     pXX  x  y   s
make_drv("p01", 2, 2, 75)
make_drv("p02", 3, 3, 293) 
make_drv("p03", 3, 3, 286)
make_drv("p04", 3, 3, 26)
make_drv("p05", 3, 3, 70)
make_drv("p06", 4, 4, 534)
make_drv("p07", 5, 5, 813)
make_drv("p08", 5, 5, 248)
make_drv("p09", 6, 6, 597)
make_drv("p10", 6, 6, 616)
make_drv("p11", 7, 7, 866)
make_drv("p12", 7, 7, 694)
make_drv("p13", 8, 8, 281)
make_drv("p14", 9, 9, 767)
make_drv("p15", 10, 10, 78)