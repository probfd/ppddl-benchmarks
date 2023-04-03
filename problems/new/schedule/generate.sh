#! /bin/bash

export PATH=../../../probfd-generators/schedule/:$PATH

# example: schedule -c 2 -u 2 -l 1000

function make-s {
    schedule -c $2 -u $3 -l $4 -n $1 \
   1> $1.pddl 2> $1-domain.pddl
}

rm -f p*.pddl

#cmd   pXX  c  u    l
make-s p01  1  2   40
make-s p02  1  3   60
make-s p03  1  4   80
make-s p04  1  5  100
make-s p05  1  6  150
make-s p06  1  7  200
make-s p07  1  8  500
make-s p08  2  2   40
make-s p09  2  3   60
make-s p10  2  4   80
make-s p11  2  5  100
make-s p12  2  6  150
make-s p13  2  7  200
make-s p14  2  8  500
make-s p15  3  2   40
make-s p16  3  3   60
make-s p17  3  4   80
make-s p18  3  5  100
make-s p19  3  6  150
make-s p20  3  7  200
make-s p21  3  8  500

rm -f generate.sh~