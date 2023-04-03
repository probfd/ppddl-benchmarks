#! /bin/bash

export PATH=../../../probfd-generators/boxworld/:$PATH

#usage: ./boxworld [-h]
#                  [-b box-count]
#                  [-c city-count]
#                  [-dc drive-cost]
#                  [-fc fly-cost]
#                  [-tlc truck-load-cost]
#                  [-tuc truck-unload-cost]
#                  [-plc plane-load-cost]
#                  [-puc plane-unload-cost]
#                  [-dn domain name]
#                  [-pn problem name]

function make-bw {
   boxworld -b $2 -c $3 -dc $4 -fc $5 -pn box-$1 -dn box-$1-domain \
   1> $1.pddl 2> $1-domain.pddl
}

#cmd    pXX  b  c dc  fc tlc tuc plc puc 
make-bw p01  2  4  5  20 #  1   1   1   1
make-bw p02  3  4  5  20 #  1   1   1   1
make-bw p03  4  4  5  20 #  1   1   1   1
make-bw p04  5  4  5  20 #  1   1   1   1
make-bw p05  3  5  5  20 #  1   1   1   1
make-bw p06  4  5  5  20 #  1   1   1   1
make-bw p07  5  5  5  20 #  1   1   1   1
make-bw p08  6  5  5  20 #  1   1   1   1
make-bw p09  4  6  5  20 #  1   1   1   1
make-bw p10  5  6  5  20 #  1   1   1   1
make-bw p11  6  6  5  20 #  1   1   1   1
make-bw p12  7  6  5  20 #  1   1   1   1
make-bw p13  5  7  5  20 #  1   1   1   1
make-bw p14  6  7  5  20 #  1   1   1   1
make-bw p15  7  7  5  20 #  1   1   1   1
make-bw p16  8  7  5  20 #  1   1   1   1
make-bw p17  6  8  5  20 #  1   1   1   1
make-bw p18  7  8  5  20 #  1   1   1   1
make-bw p19  8  8  5  20 #  1   1   1   1
make-bw p20  9  8  5  20 #  1   1   1   1

rm -f generate.sh~
