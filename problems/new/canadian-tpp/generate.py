#! /usr/bin/python3

import os
import subprocess
import glob
import sys

PATH="../../../probfd-generators/canadian-tpp"

DIR = os.path.dirname(os.path.realpath(__file__))

def make_tpp(problem, markets, goods, seed):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    call_args = [
        os.path.join(PATH, "tpp"),
        "-m", str(markets),
        "-g", str(goods),
        "-e", "2",
        "--mce", "1",
        "--xce", "25",
        "--mcg", "1",
        "--xcg", "25",
        "-s", str(seed),
        "--domain-file", os.path.join(DIR, f"{problem}-domain.pddl"),
        "--problem-file", os.path.join(DIR, problem_filename)]
    subprocess.call(call_args, stdout=sys.stdout, stderr=sys.stderr)

for file in glob.glob("p*.pddl"):
    os.remove(file)

#cmd     pXX  m  g      s
make_tpp("p01", 4, 4, 163881)
make_tpp("p02", 4, 4, 197122)
make_tpp("p03", 4, 4, 231218)
make_tpp("p04", 4, 4, 315981)
make_tpp("p05", 4, 4, 319860)
make_tpp("p06", 4, 4, 359314)
make_tpp("p07", 4, 4, 363164)
make_tpp("p08", 4, 4, 487533)
make_tpp("p09", 4, 4, 546889)
make_tpp("p10", 4, 4, 975098)

if os.path.exists("problem.budget"):
    os.remove("problem.budget")