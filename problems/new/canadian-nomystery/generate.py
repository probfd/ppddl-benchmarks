#! /usr/bin/python3

import shutil
import os
import subprocess
import glob

PATH="../../../probfd-generators/canadian-nomystery"

def make_nomys(problem, l, p, s):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    call_args = [
        os.path.join(PATH, "solver"),
        "-l", str(l),
        "-p", str(p),
        "-n", "2",
        "-z", "200",
        "-x", "200",
        "-s", str(s),
        "--domain-file", f"{problem}-domain.pddl",
        "--problem-file", problem_filename]
    subprocess.call(call_args)

for file in glob.glob("p*.pddl"):
    os.remove(file)

#cmd       pXX  l  p      s
make_nomys("p01", 4, 5, 114760)
make_nomys("p02", 4, 5, 223535)
make_nomys("p03", 4, 5, 388999)
make_nomys("p04", 4, 5, 834765)
make_nomys("p05", 4, 5, 964115)
make_nomys("p06", 5, 4, 530360)
make_nomys("p07", 5, 4, 756926)
make_nomys("p08", 5, 4, 808550)
make_nomys("p09", 5, 4, 928032)
make_nomys("p10", 5, 4, 957521)