#! /bin/bash

export PATH=../../../probfd-generators/blocksworld/:$PATH

function make-bw {
   blocksworld -c $2 -C $3 -g $4 $1 `bwstates -s 2 -n $5` \
   1> $1.pddl 2> $1-domain.pddl
}

#cmd    pXX c C  n
make-bw p01 1 1  5
make-bw p02 3 2  5
make-bw p03 1 1  6
make-bw p04 3 2  6
make-bw p05 1 1  7
make-bw p06 3 2  7
make-bw p07 1 1  8
make-bw p08 3 2  8
make-bw p09 1 1  9
make-bw p10 3 2  9
make-bw p11 1 1 10
make-bw p12 3 2 10
make-bw p13 1 1 11
make-bw p14 3 2 11
make-bw p15 1 1 12
make-bw p16 3 2 12
make-bw p17 1 1 13
make-bw p18 3 2 13
make-bw p19 1 1 14
make-bw p20 3 2 14
make-bw p21 1 1 15
make-bw p22 3 2 15
make-bw p23 1 1 16
make-bw p24 3 2 16

rm -f generate.sh~
