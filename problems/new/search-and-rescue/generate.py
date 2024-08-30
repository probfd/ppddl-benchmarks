#! /usr/bin/python3

import shutil
import os
import subprocess
import glob

PATH="../../../probfd-generators/search-and-rescue"
DIR = os.path.dirname(os.path.realpath(__file__))

#usage: generate-SnR [options]
#options:
#  -z z       number of zones
#  -h         display this help and exit

def make_SnR(problem, num_zones):
    problem_filename = f"{problem}.pddl"
    print(f"Generating problem {problem_filename}")
    with open(problem_filename, "w") as file:
        subprocess.call([os.path.join(PATH, "generate-SnR"), "-z", str(num_zones)], stdout=file)

for file in glob.glob("p*.pddl"):
    os.remove(file)
    
shutil.copyfile(os.path.join(PATH, "domain.pddl"), os.path.join(DIR, "domain.pddl"))

#cmd     pXX  z
make_SnR("p01", num_zones=4)
make_SnR("p02", num_zones=5)
make_SnR("p03", num_zones=6)
make_SnR("p04", num_zones=8)
make_SnR("p05", num_zones=10)
make_SnR("p06", num_zones=12)
make_SnR("p07", num_zones=14)
make_SnR("p08", num_zones=16)
make_SnR("p09", num_zones=20)
make_SnR("p10", num_zones=25)
make_SnR("p11", num_zones=30)
make_SnR("p12", num_zones=35)
make_SnR("p13", num_zones=40)
make_SnR("p14", num_zones=45)
make_SnR("p15", num_zones=50)