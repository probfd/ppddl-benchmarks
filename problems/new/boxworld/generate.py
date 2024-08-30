#! /usr/bin/python3

import shutil
import os
import subprocess
import glob

PATH="../../../probfd-generators/boxworld"

def make_box(problem, b, c, dc, fc, tlc, tuc, plc, puc):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as problem_file, open(f"{problem}-domain.pddl", "w") as domain_file:
        call_args = [
            os.path.join(PATH, "boxworld"),
            "-b", str(b),
            "-c", str(c),
            "-dc", str(dc),
            "-fc", str(fc),
            "-pn", f"box-{problem}",
            "-dn", f"box-{problem}-domain",
            "-tlc", str(tlc),
            "-tuc", str(tuc),
            "-plc", str(plc),
            "-puc", str(puc)]
        subprocess.call(call_args, stdout=problem_file, stderr=domain_file)

for file in glob.glob("p*.pddl"):
    os.remove(file)

#cmd    pXX  b  c dc  fc tlc tuc plc puc 
make_box("p01", 2, 4, 5, 20, 1, 1, 1, 1)
make_box("p02", 3, 4, 5, 20, 1, 1, 1, 1)
make_box("p03", 4, 4, 5, 20, 1, 1, 1, 1)
make_box("p04", 5, 4, 5, 20, 1, 1, 1, 1)
make_box("p05", 6, 4, 5, 20, 1, 1, 1, 1)
make_box("p06", 3, 5, 5, 20, 1, 1, 1, 1)
make_box("p07", 4, 5, 5, 20, 1, 1, 1, 1)
make_box("p08", 5, 5, 5, 20, 1, 1, 1, 1)
make_box("p09", 6, 5, 5, 20, 1, 1, 1, 1)
make_box("p10", 7, 5, 5, 20, 1, 1, 1, 1)
make_box("p11", 4, 6, 5, 20, 1, 1, 1, 1)
make_box("p12", 5, 6, 5, 20, 1, 1, 1, 1)
make_box("p13", 6, 6, 5, 20, 1, 1, 1, 1)
make_box("p14", 7, 6, 5, 20, 1, 1, 1, 1)
make_box("p15", 8, 6, 5, 20, 1, 1, 1, 1)
make_box("p16", 5, 7, 5, 20, 1, 1, 1, 1)
make_box("p17", 6, 7, 5, 20, 1, 1, 1, 1)
make_box("p18", 7, 7, 5, 20, 1, 1, 1, 1)
make_box("p19", 8, 7, 5, 20, 1, 1, 1, 1)
make_box("p20", 9, 7, 5, 20, 1, 1, 1, 1)