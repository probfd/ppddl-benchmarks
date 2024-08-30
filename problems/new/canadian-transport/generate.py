#! /usr/bin/python3

import os
import subprocess
import glob
import shutil

PATH="../../../probfd-generators/canadian-transport"

DIR = os.path.dirname(os.path.realpath(__file__))

def make_problem(problem, cost_mode, cities, nodes, size, degree, mindistance, trucks, packages, seed):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(os.path.join(DIR, problem_filename), "w") as file:
        call_args = [
            "python",
            os.path.join(PATH, "generate.py"),
            str(cost_mode),
            str(cities),
            str(nodes),
            str(size),
            str(degree),
            str(mindistance),
            str(trucks),
            str(packages),
            str(seed)]
        subprocess.call(call_args, stdout=file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

shutil.copyfile(os.path.join(PATH, "domain.pddl"), os.path.join(DIR, "domain.pddl"))

# <cost-mode:DISTANCE,SIZE,SQUARE_SIZE> <cities> <nodes> <size^(1/2)> <degree> <mindistance> <nr-trucks> <nr-packages> <seed>")
make_problem("p01", "distance", 1, 4, 100, 4, 100, 1, 1, 47144)
make_problem("p02", "distance", 1, 4,  100, 4,  100, 1, 2,   144)
make_problem("p03", "distance", 1, 4,  140, 4,  140, 1, 2, 36069)
make_problem("p04", "distance", 1, 4,  180, 4,  180, 1, 2,  155)
make_problem("p05", "distance", 1, 5,  180, 5,  180, 1, 2, 5091)
make_problem("p06", "distance", 1, 5,  180, 5,  180, 1, 3, 13566)
make_problem("p07", "distance", 1, 5,  220, 5,  220, 1, 3, 36069)
make_problem("p08", "distance", 1, 5,  260, 5,  260, 1, 3, 15535)
make_problem("p09", "distance", 1, 6,  260, 6,  260, 1, 3, 50961)
make_problem("p10", "distance", 1, 6,  260, 6,  260, 1, 4, 34477)
make_problem("p11", "distance", 1, 6,  300, 6,  300, 1, 4,     4)
make_problem("p12", "distance", 1, 6,  340, 6,  340, 1, 4, 36069)
make_problem("p13", "distance", 1, 7,  340, 7,  340, 1, 4, 15535)
make_problem("p14", "distance", 1, 7,  340, 7,  340, 1, 5, 50961)
make_problem("p15", "distance", 1, 7,  380, 7,  380, 1, 5, 34477)
make_problem("p16", "distance", 1, 7,  420, 7,  420, 1, 5,  4714)
make_problem("p17", "distance", 1, 8,  420, 8,  420, 1, 5, 36069)
make_problem("p18", "distance", 1, 8,  420, 8,  420, 1, 6, 15535)
make_problem("p19", "distance", 1, 8,  460, 8,  460, 1, 6, 50961)
make_problem("p20", "distance", 1, 8,  500, 8,  500, 1, 6, 34477)