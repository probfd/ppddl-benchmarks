#! /usr/bin/python3

import os
import subprocess
import glob
import shutil

PATH="../../../probfd-generators/elevators"

DIR = os.path.dirname(os.path.realpath(__file__))

def make_elevators(problem, floors, positions, elevators, coins, seed):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(os.path.join(DIR, problem_filename), "w") as file:
        call_args = [
            os.path.join(PATH, "elevators"),
            str(seed),
            str(floors),
            str(positions),
            str(elevators),
            str(coins),
            "0.3333"]
        subprocess.call(call_args, stdout=file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

shutil.copyfile(os.path.join(PATH, "domain.pddl"), os.path.join(DIR, "domain.pddl"))

# n = floors, m = positions, e = elevators, c = coins

#cmd           pXX  n  m e  c  seed
make_elevators("p01", 3, 6, 3, 5, 21192)
make_elevators("p02", 3, 6, 4, 5, 17938)
make_elevators("p03", 3, 7, 4, 5, 27049)
make_elevators("p04", 3, 7, 4, 6, 24676)
make_elevators("p05", 3, 8, 4, 6, 1096)
make_elevators("p06", 3, 8, 4, 7, 4968)
make_elevators("p07", 3, 8, 5, 7, 21143)
make_elevators("p08", 3, 9, 5, 7, 29838)
make_elevators("p09", 3, 9, 5, 8, 21687)
make_elevators("p10", 3, 10, 5, 8, 25489)
make_elevators("p11", 3, 10, 5, 9, 3382)
make_elevators("p12", 3, 11, 5, 9, 17332)
make_elevators("p13", 3, 11, 5, 10, 15003)
make_elevators("p14", 3, 12, 5, 10, 9142)
make_elevators("p15", 3, 12, 5, 11, 22270)
make_elevators("p16", 4, 7, 5, 7, 33844)
make_elevators("p17", 4, 8, 5, 7, 47010)
make_elevators("p18", 4, 8, 5, 8, 17133)
make_elevators("p19", 4, 9, 5, 8, 3959)
make_elevators("p20", 4, 9, 5, 9, 46335)