#! /bin/bash

export PATH=../../../probfd-generators/probabilistic/elevators/:$PATH

function make-elevators {
    elevators $6 $2 $3 $4 $5 0.3333 > $1.pddl
}

# n = floors, m = positions, e = elevators, c = coins

#cmd           pXX  n  m e c seed
make-elevators p01  3  4 2 3 17332
make-elevators p02  3  4 2 3 15003
make-elevators p03  3  4 2 3 9142
make-elevators p04  3  4 2 3 22270
make-elevators p05  3  4 2 3 21192
make-elevators p06  3  8 2 6 17938
make-elevators p07  3  8 2 6 27049
make-elevators p08  3  8 2 6 24676
make-elevators p09  3  8 2 6 1096
make-elevators p10  3  8 2 6 4968
make-elevators p11  3 12 3 9 21143
make-elevators p12  3 12 3 9 29838
make-elevators p13  3 12 3 9 21687
make-elevators p14  3 12 3 9 25489
make-elevators p15  3 12 3 9 3382

rm -f generate.sh~