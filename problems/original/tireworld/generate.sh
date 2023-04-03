#! /bin/bash

export PATH=../../../probfd-generators/probabilistic/tireworld/:$PATH

function make-tw {
    tire --nodes $2 --edges $3 --prob 0.5 --seed $4 > $1.pddl
}

# n=nodes, e=edges

#cmd    pXX   n  e   seed
make-tw p01  17  0  28460
make-tw p02  19  0  28845
make-tw p03  21  0   4903
make-tw p04  23  0  15471
make-tw p05  25  0  17596
make-tw p06  27  0  29082
make-tw p07  29  0   3597
make-tw p08  31  0  15272
make-tw p09  33  0  26680
make-tw p10  35  0    435
make-tw p11  37  0   4372
make-tw p12  39  0  18652
make-tw p13  41  0  17711
make-tw p14  43  0  12594
make-tw p15  45  0  26433

rm -f generate.sh~