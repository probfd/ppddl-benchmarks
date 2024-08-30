#! /usr/bin/python3

import os
import subprocess
import glob

PATH="../../../probfd-generators/schedule-ssp"
DIR = os.path.dirname(os.path.realpath(__file__))

def make_s(problem, c, u, l, p, r):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as problem_file, open(f"{problem}-domain.pddl", "w") as domain_file:
        call_args = [
            os.path.join(PATH, "schedule"),
            "-c", str(c),
            "-u", str(u),
            "-l", str(l),
            "-n", problem,
            "-p", str(p),
            "-r", str(r)
        ]
        subprocess.call(call_args, stdout=problem_file, stderr=domain_file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

#cmd   pXX  c  u    l p r
make_s("p01", 1, 10, 50, 2, 5)
make_s("p02", 1, 20, 100, 3, 5)
make_s("p03", 1, 30, 150, 4, 5)
make_s("p04", 1, 40, 200, 5, 5)
make_s("p05", 1, 50, 250, 6, 5)
make_s("p06", 1, 60, 300, 7, 5)
make_s("p07", 2, 2, 50, 3, 5)
make_s("p08", 2, 3, 60, 3, 5)
make_s("p09", 2, 4, 70, 3, 5)
make_s("p10", 2, 4, 75, 4, 5)
make_s("p11", 2, 5, 80, 4, 5)
make_s("p12", 2, 6, 90, 4, 5)
make_s("p13", 2, 7, 100, 4, 5)
make_s("p14", 3, 3, 40, 2, 5)
make_s("p15", 3, 4, 50, 2, 5)
make_s("p16", 3, 5, 60, 2, 5)
make_s("p17", 3, 5, 65, 3, 5)
make_s("p18", 3, 6, 70, 3, 5)
make_s("p19", 3, 7, 80, 3, 5)
make_s("p20", 3, 8, 90, 3, 5)