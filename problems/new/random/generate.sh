#! /bin/bash

export PATH=../../../probfd-generators/probabilistic/elevators/:$PATH

function make-random {
    rgen.reset $2 > $1.pddl
}


#cmd        pXX  seed
make-random p01   862
make-random p02    51
make-random p03   538
make-random p04   256
make-random p05    36
make-random p06   598
make-random p07   830
make-random p08   718
make-random p09    99
make-random p10   180
make-random p11   575
make-random p12   832
make-random p13   825
make-random p14   999
make-random p15   860

rm -f generate.sh~