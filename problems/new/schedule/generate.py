#! /usr/bin/python3

import os
import subprocess
import glob

PATH="../../../probfd-generators/schedule"
DIR = os.path.dirname(os.path.realpath(__file__))

def make_s(problem, c, u, l, p):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as problem_file, open(f"{problem}-domain.pddl", "w") as domain_file:
        call_args = [
            os.path.join(PATH, "schedule"),
            "-c", str(c),
            "-u", str(u),
            "-l", str(l),
            "-n", problem,
            "-p", str(p)
        ]
        subprocess.call(call_args, stdout=problem_file, stderr=domain_file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

#cmd   pXX  c  u    l p
make_s("p01", 1, 10, 50, 2)
make_s("p02", 1, 15, 100, 3)
make_s("p03", 1, 20, 150, 4)
make_s("p04", 1, 25, 200, 5)
make_s("p05", 1, 30, 250, 6)
make_s("p06", 2, 2, 50, 2)
make_s("p07", 2, 3, 60, 3)
make_s("p08", 2, 4, 70, 3)
make_s("p09", 2, 5, 80, 4)
make_s("p10", 2, 6, 90, 4)
make_s("p11", 3, 3, 40, 2)
make_s("p12", 3, 4, 50, 2)
make_s("p13", 3, 5, 60, 3)
make_s("p14", 3, 6, 70, 3)
make_s("p15", 3, 7, 80, 4)