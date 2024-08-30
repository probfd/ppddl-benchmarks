#! /usr/bin/python3

import shutil
import os
import subprocess
import glob

PATH="../../../probfd-generators/ex-blocksworld"
DIR = os.path.dirname(os.path.realpath(__file__))

def make_ex_bw(problem, n, N, seed):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as file:
        blocks = subprocess.check_output([os.path.join(PATH, "bwstates"), "-s", "2", "-n", str(N), "-r", str(seed)])
        blocks = blocks.decode().replace('\n', ' ').replace('\r', '').split()
        call_args = [os.path.join(PATH, "ex-blocksworld"), problem, str(n), *blocks]
        subprocess.call(call_args, stdout=file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

shutil.copyfile(os.path.join(PATH, "domain.pddl"), os.path.join(DIR, "domain.pddl"))

#          pXX    n  N  s
make_ex_bw("p01", 2, 5, 1)
make_ex_bw("p02", 3, 5, 2)
make_ex_bw("p03", 3, 6, 3)
make_ex_bw("p04", 4, 6, 4)
make_ex_bw("p05", 5, 7, 5)
make_ex_bw("p06", 6, 8, 6)
make_ex_bw("p07", 7, 9, 7)
make_ex_bw("p08", 8, 10, 8)
make_ex_bw("p09", 9, 11, 9)
make_ex_bw("p10", 10, 12, 10)
make_ex_bw("p11", 11, 13, 11)
make_ex_bw("p12", 12, 14, 12)
make_ex_bw("p13", 13, 15, 13)
make_ex_bw("p14", 14, 16, 14)
make_ex_bw("p15", 15, 17, 15)