#! /usr/bin/python3

import shutil
import os
import subprocess
import glob

PATH="../../../probfd-generators/triangle-tireworld"
DIR = os.path.dirname(os.path.realpath(__file__))

def make_tri(problem, n):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as problem_file:
        call_args = [
            "python",
            os.path.join(PATH, "generate.py"),
            "-n", str(n)
        ]
        subprocess.call(call_args, stdout=problem_file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

shutil.copyfile(os.path.join(PATH, "domain.pddl"), os.path.join(DIR, "domain.pddl"))

#cmd     pXX n
make_tri("p01", 1)
make_tri("p02", 2)
make_tri("p03", 3)
make_tri("p04", 4)
make_tri("p05", 5)
make_tri("p06", 6)
make_tri("p07", 7)
make_tri("p08", 8)
make_tri("p09", 9)
make_tri("p10", 10)
make_tri("p11", 11)
make_tri("p12", 12)
make_tri("p13", 13)
make_tri("p14", 14)
make_tri("p15", 15)
make_tri("p16", 16)
make_tri("p17", 17)
make_tri("p18", 18)
make_tri("p19", 19)
make_tri("p20", 20)