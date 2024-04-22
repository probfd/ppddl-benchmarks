#! /bin/bash

export PATH=../../../probfd-generators/canadian-transport/:$PATH

function make-problem {
   generator.py $2 $3 $4 $5 $6 $7 $8 $9 ${10} > $1.pddl
}

# <cost-mode:DISTANCE,SIZE,SQUARE_SIZE> <cities> <nodes> <size^(1/2)> <degree> <mindistance> <nr-trucks> <nr-packages> <seed>")
SEED=2024

make-problem p01 distance 1 4  100 4  100 1 1 47144
make-problem p02 distance 1 4  100 4  100 1 2   144
make-problem p03 distance 1 4  140 4  140 1 2 36069
make-problem p04 distance 1 4  180 4  180 1 2   155
make-problem p05 distance 1 5  180 5  180 1 2  5091
make-problem p06 distance 1 5  180 5  180 1 3 13566
make-problem p07 distance 1 5  220 5  220 1 3 36069
make-problem p08 distance 1 5  260 5  260 1 3 15535
make-problem p09 distance 1 6  260 6  260 1 3 50961
make-problem p10 distance 1 6  260 6  260 1 4 34477
make-problem p11 distance 1 6  300 6  300 1 4     4
make-problem p12 distance 1 6  340 6  340 1 4 36069
make-problem p13 distance 1 7  340 7  340 1 4 15535
make-problem p14 distance 1 7  340 7  340 1 5 50961
make-problem p15 distance 1 7  380 7  380 1 5 34477
make-problem p16 distance 1 7  420 7  420 1 5  4714
make-problem p17 distance 1 8  420 8  420 1 5 36069
make-problem p18 distance 1 8  420 8  420 1 6 15535
make-problem p19 distance 1 8  460 8  460 1 6 50961
make-problem p20 distance 1 8  500 8  500 1 6 34477
