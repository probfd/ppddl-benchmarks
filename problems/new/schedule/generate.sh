#! /bin/bash

export PATH=../../../probfd-generators/schedule/:$PATH

# example: schedule -c 2 -u 2 -l 1000 -p 2

function make-s {
    schedule -c $2 -u $3 -l $4 -n $1 -p $5 \
   1> $1.pddl 2> $1-domain.pddl
}

rm -f p*.pddl

#cmd   pXX  c  u    l p
make-s p01  1 10   50 2
make-s p02  1 15  100 3
make-s p03  1 20  150 4
make-s p04  1 25  200 5
make-s p05  1 30  250 6
make-s p06  2  2   50 2
make-s p07  2  3   60 3
make-s p08  2  4   70 3
make-s p09  2  5   80 4
make-s p10  2  6   90 4
make-s p11  3  3   40 2
make-s p12  3  4   50 2
make-s p13  3  5   60 3
make-s p14  3  6   70 3
make-s p15  3  7   80 4

rm -f generate.sh~