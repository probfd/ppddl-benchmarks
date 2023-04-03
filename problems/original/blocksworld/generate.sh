#! /bin/bash

export PATH=../../../probfd-generators/blocksworld/:$PATH

function make-bw {
   blocksworld -c $2 -C $3 $1 `bwstates -s 2 -n $4` \
   1> /dev/null 2> $1-domain.pddl
}

#cmd    pXX  c  C  n
make-bw p01  0  0  5
make-bw p02  1  1  5
make-bw p03  1  2  5
make-bw p04  2  1  5
make-bw p05  0  0 10
make-bw p06  1  1 10
make-bw p07  1  2 10
make-bw p08  3  2 10
make-bw p09  0  0 14
make-bw p10  1  1 14
make-bw p11  1  2 14
make-bw p12  3  2 14
make-bw p13  0  0 18
make-bw p14  1  1 18
make-bw p15  3  2 18

rm -f generate.sh~
