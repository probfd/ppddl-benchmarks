#! /usr/bin/python3

import shutil
import os
import subprocess
import glob

PATH="../../../probfd-generators/sysAdmin-SSP"
DIR = os.path.dirname(os.path.realpath(__file__))

#usage: generate-SA [options]
#options:
#  -n n        number of nodes in the loop
#  -l l        number of additional links
#  -s s        random number generator seed
#  -?          display this help and exit

def make_SA(problem, nodes, links, seed):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as problem_file, open(f"{problem}-domain.pddl", "w") as domain_file:
        call_args = [
            os.path.join(PATH, "generate-SA"),
            "-n", str(nodes),
            "-l", str(links),
            "-s", str(seed)
        ]
        subprocess.call(call_args, stdout=domain_file, stderr=problem_file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

#cmd    pXX    n    l      s
make_SA("p01", 4, 1, 14123)
make_SA("p02", 4, 2, 40127)
make_SA("p03", 5, 3, 27051)
make_SA("p04", 5, 5, 31353)
make_SA("p05", 6, 7, 40384)
make_SA("p06", 6, 11, 18445)
make_SA("p07", 7, 13, 32510)
make_SA("p08", 7, 17, 10930)
make_SA("p09", 8, 19, 631)
make_SA("p10", 8, 29, 32054)
make_SA("p11", 9, 31, 15373)
make_SA("p12", 9, 43, 27160)
make_SA("p13", 10, 47, 34795)
make_SA("p14", 10, 61, 41334)
make_SA("p15", 11, 67, 36993)
make_SA("p16", 11, 79, 49847)
make_SA("p17", 12, 83, 32952)
make_SA("p18", 12, 97, 695)
make_SA("p19", 13, 101, 24043)
make_SA("p20", 13, 127, 49748)