
import os, shutil

DOMAIN = "canadian-nomystery"
SCALE = [1.0, 1.2, 1.4, 1.6, 1.8, 2.0]
PROBLEMS = ["p%02d-problem.pddl" % i for i in range(1, 11)]
BUDGET = [
]

if __name__ == "__main__":
    for p in PROBLEMS:
        b = int(open(os.path.join("base", "%s.budget" % p[:-5])).read())
        BUDGET.append(b)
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
