#! /usr/bin/python3

import shutil
import os
import subprocess
import glob

PATH="../../../probfd-generators/blocksworld"

def make_bw(problem, c, C, n, seed):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as problem_file, open(f"{problem}-domain.pddl", "w") as domain_file:
        blocks = subprocess.check_output([os.path.join(PATH, "bwstates"), "-s", "2", "-n", str(n), "-r", str(seed)])
        blocks = blocks.decode().replace('\n', ' ').replace('\r', '').split()
        call_args = [os.path.join(PATH, "blocksworld"), "-c", str(c), "-C", str(C), problem, *blocks]
        subprocess.call(call_args, stdout=problem_file, stderr=domain_file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

#cmd    pXX c C  n seed
make_bw("p01", 1, 1, 6, 38749)
make_bw("p02", 3, 2, 6, 8231) 
make_bw("p03", 1, 1, 7, 19173)
make_bw("p04", 3, 2, 7, 46277)
make_bw("p05", 1, 1, 8, 35947)
make_bw("p06", 3, 2, 8, 11139)
make_bw("p07", 1, 1, 9, 29705)
make_bw("p08", 3, 2, 9, 39274)
make_bw("p09", 1, 1, 10, 35718)
make_bw("p10", 3, 2, 10, 4924)
make_bw("p11", 1, 1, 11, 7471)
make_bw("p12", 3, 2, 11, 48371)
make_bw("p13", 1, 1, 12, 10903)
make_bw("p14", 3, 2, 12, 26073)
make_bw("p15", 1, 1, 13, 42855)
make_bw("p16", 3, 2, 13, 19842)
make_bw("p17", 1, 1, 14, 43267)
make_bw("p18", 3, 2, 14, 45578)
make_bw("p19", 1, 1, 15, 15927)
make_bw("p20", 3, 2, 15, 35814)
#make_bw("p21", 1, 1, 16, 44180)
#make_bw("p22", 3, 2, 16, 23147)
#make_bw("p23", 1, 1, 17, 2002)
#make_bw("p24", 3, 2, 17, 14392)