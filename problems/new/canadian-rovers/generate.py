#! /usr/bin/python3

import os
import subprocess
import glob

PATH="../../../probfd-generators/canadian-rovers"

def make_rovers(problem, w, o, g, s):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    call_args = [
        os.path.join(PATH, "solver"),
        str(s),
        "1",
        str(w),
        str(o),
        "2",
        str(g),
        "1",
        "1",
        "--domain-file", f"{problem}-domain.pddl",
        "--problem-file", problem_filename]
    subprocess.call(call_args)

for file in glob.glob("p*.pddl"):
    os.remove(file)

#cmd        pXX  w o g      s
make_rovers("p01", 3, 2, 2, 265340)
make_rovers("p02", 3, 2, 2, 859466)
make_rovers("p03", 3, 2, 3, 479795)
make_rovers("p04", 3, 2, 3, 782453)
make_rovers("p05", 3, 2, 4, 323227)
make_rovers("p06", 3, 2, 4, 659255)
make_rovers("p07", 3, 3, 5, 598364)
make_rovers("p08", 3, 3, 5, 715297)
make_rovers("p09", 3, 3, 6, 178341)
make_rovers("p10", 3, 3, 6, 527693)

if os.path.exists("problem.budget"):
    os.remove("problem.budget")