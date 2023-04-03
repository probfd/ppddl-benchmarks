
import os, shutil

DOMAIN = "canadian-rovers"
SCALE = [1.0, 1.2, 1.4, 1.6, 1.8, 2.0]
PROBLEMS = ["p%02d-problem.pddl" % i for i in range(1, 11)]
BUDGET = [
    25,
    34,
    61,
    45,
    41,
    19,
    43,
    22,
    19,
    33,
]

if __name__ == "__main__":
    for scale in SCALE:
        dirname = os.path.join("scaled", "%s-%03d" % (DOMAIN, scale * 100))
        if os.path.exists(dirname):
            shutil.rmtree(dirname)
        shutil.copytree("base", dirname)
        i = 0
        for p in PROBLEMS:
            with open(os.path.join(dirname, "%s.budget" % PROBLEMS[i][:-5]), "w") as f:
                f.write(str(int(float(BUDGET[i]) * scale)))
            i += 1
