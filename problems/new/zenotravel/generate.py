#! /usr/bin/python3

import shutil
import os
import subprocess
import glob

PATH="../../../probfd-generators/zenotravel"
DIR = os.path.dirname(os.path.realpath(__file__))

def make_zt(problem, cities, persons, aircrafts, seed):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as problem_file:
        call_args = [
            os.path.join(PATH, "zeno"),
            "--cities", str(cities),
            "--persons", str(persons),
            "--aircrafts", str(aircrafts),
            "--seed", str(seed)
        ]
        subprocess.call(call_args, stdout=problem_file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

shutil.copyfile(os.path.join(PATH, "domain.pddl"), os.path.join(DIR, "domain.pddl"))

#cmd    pXX  c  p  a      s
make_zt("p01", 2, 2, 2, 38)
make_zt("p02", 3, 2, 2, 17462)
make_zt("p03", 3, 3, 2, 3674)
make_zt("p04", 3, 2, 3, 12861)
make_zt("p05", 3, 3, 3, 24056)
make_zt("p06", 4, 3, 2, 6554)
make_zt("p07", 4, 3, 3, 24564)
make_zt("p08", 4, 4, 3, 27436)
make_zt("p09", 4, 3, 4, 29223)
make_zt("p10", 4, 4, 4, 7229)
make_zt("p11", 5, 4, 3, 21350)
make_zt("p12", 5, 4, 4, 14893)
make_zt("p13", 5, 5, 4, 12510)
make_zt("p14", 5, 4, 5, 11709)
make_zt("p15", 5, 5, 5, 24164)
make_zt("p16", 6, 5, 4, 4860)
make_zt("p17", 6, 5, 5, 11053)
make_zt("p18", 6, 6, 5, 12866)
make_zt("p19", 6, 5, 6, 24633)
make_zt("p20", 6, 6, 6, 24874)