#! /bin/bash

export PATH=../../../probfd-generators/canadian-transport/:$PATH

function make-problem {
   generator.py $2 $3 $4 $5 $6 $7 $8 $9 ${10} > $1.pddl
}

# <cost-mode:DISTANCE,SIZE,SQUARE_SIZE> <cities> <nodes> <size^(1/2)> <degree> <mindistance> <nr-trucks> <nr-packages> <seed>")
SEED=2024

make-problem p01 distance 2 2 100 2 100 2 2 $SEED
make-problem p02 distance 2 2 100 2 100 2 3 $SEED
make-problem p03 distance 2 2 100 2 100 3 3 $SEED
make-problem p04 distance 3 2 100 2 100 3 3 $SEED

make-problem p05 distance 3 3 100 2 100 3 3 $SEED
make-problem p06 distance 3 3 100 2 100 3 4 $SEED
make-problem p07 distance 3 3 100 2 100 4 4 $SEED
make-problem p08 distance 4 3 100 2 100 4 4 $SEED

make-problem p09 distance 4 4 100 2 100 4 4 $SEED
make-problem p10 distance 4 4 100 2 100 4 5 $SEED
make-problem p11 distance 4 4 100 2 100 5 5 $SEED
make-problem p12 distance 5 4 100 2 100 5 5 $SEED

make-problem p13 distance 5 5 100 2 100 5 5 $SEED
make-problem p14 distance 5 5 100 2 100 5 6 $SEED
make-problem p15 distance 5 5 100 2 100 6 6 $SEED
make-problem p16 distance 6 5 100 2 100 6 6 $SEED

make-problem p17 distance 6 6 100 2 100 6 6 $SEED
make-problem p18 distance 6 6 100 2 100 6 7 $SEED
make-problem p19 distance 6 6 100 2 100 7 7 $SEED
make-problem p20 distance 7 6 100 2 100 7 7 $SEED
