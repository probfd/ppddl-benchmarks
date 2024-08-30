#! /usr/bin/python3

import shutil
import os
import subprocess
import glob

PATH="../../../probfd-generators/rectangle-tireworld"
DIR = os.path.dirname(os.path.realpath(__file__))

#usage: generate-RTW [options]
#options:
#  -x x    width of the rectangle world
#  -y y    height of the rectangle world
#  -h h    number of horizontal lines in the rectangle world
#  -v v    number of vertical lines in the rectangle world
#  -u u    number of unsafe points in the rectangle world
#  -s s    random number generator seed
#  -?      display this help and exit

def make_rtw(problem, width, height, h_lines, v_lines, num_unsafe, seed):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as file:
        call_args = [
            os.path.join(PATH, "generate-RTW"),
            "-x", str(width),
            "-y", str(height),
            "-h", str(h_lines),
            "-v", str(v_lines),
            "-u", str(num_unsafe),
            "-s", str(seed)
        ]
        subprocess.call(call_args, stdout=file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

shutil.copyfile(os.path.join(PATH, "domain.pddl"), os.path.join(DIR, "domain.pddl"))


#cmd     pXX  x  y  h  v   u  s
make_rtw("p01", 5, 5, 2, 2, 0, 1)
make_rtw("p02", 5, 5, 2, 3, 15, 2)
make_rtw("p03", 7, 7, 4, 3, 0, 3)
make_rtw("p04", 7, 7, 3, 4, 20, 4)
make_rtw("p05", 9, 9, 3, 5, 30, 5)
make_rtw("p06", 11, 11, 4, 3, 40, 6)
make_rtw("p07", 11, 11, 3, 5, 80, 7)
make_rtw("p08", 11, 11, 6, 7, 80, 8)
make_rtw("p09", 15, 15, 4, 4, 60, 9)
make_rtw("p10", 15, 15, 10, 10, 150, 10)
make_rtw("p11", 20, 20, 5, 5, 80, 11)
make_rtw("p12", 20, 20, 15, 15, 300, 12)
make_rtw("p13", 30, 30, 8, 8, 100, 13)
make_rtw("p14", 30, 30, 25, 20, 700, 14)
make_rtw("p15", 60, 60, 15, 25, 1500, 15)