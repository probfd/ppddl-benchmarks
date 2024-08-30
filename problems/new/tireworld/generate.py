#! /usr/bin/python3

import shutil
import os
import subprocess
import glob

PATH="../../../probfd-generators/tireworld"
DIR = os.path.dirname(os.path.realpath(__file__))

def make_tw(problem, nodes, edges, seed):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as problem_file:
        call_args = [
            os.path.join(PATH, "tire"),
            "--nodes", str(nodes),
            "--edges", str(edges),
            "--prob", "0.5",
            "--seed", str(seed)
        ]
        subprocess.call(call_args, stdout=problem_file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

shutil.copyfile(os.path.join(PATH, "domain.pddl"), os.path.join(DIR, "domain.pddl"))

#cmd    pXX   n  e   seed
make_tw("p01", 17, 0, 28460)
make_tw("p02", 19, 0, 28845)
make_tw("p03", 21, 0, 4903)
make_tw("p04", 23, 0, 15471)
make_tw("p05", 25, 0, 17596)
make_tw("p06", 27, 0, 29082)
make_tw("p07", 29, 0, 3597)
make_tw("p08", 31, 0, 15272)
make_tw("p09", 33, 0, 26680)
make_tw("p10", 35, 0, 435)
make_tw("p11", 37, 0, 4372)
make_tw("p12", 39, 0, 18652)
make_tw("p13", 41, 0, 17711)
make_tw("p14", 43, 0, 12594)
make_tw("p15", 45, 0, 26433)