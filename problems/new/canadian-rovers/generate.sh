#! /bin/bash
export PATH=../../../probfd-generators/canadian-rovers/:$PATH

MPROB=200
XPROB=200

function make-rovers {
   rovers $5 1 $2 $3 2 $4 1 1 --domain-file $1-domain.pddl --problem-file $1-problem.pddl > /dev/null #--budget-file $1-problem.budget
}

# w=waypoints, o=objectives, g=goals, s=seed

#cmd        pXX  w o g      s
make-rovers p01  3 2 2 265340
make-rovers p02  3 2 2 859466
make-rovers p03  3 2 3 479795
make-rovers p04  3 2 3 782453
make-rovers p05  3 2 4 323227
make-rovers p06  3 2 4 659255
make-rovers p07  3 3 5 598364
make-rovers p08  3 3 5 715297
make-rovers p09  3 3 6 178341
make-rovers p10  3 3 6 527693

rm -f generate.sh~ problem.budget

