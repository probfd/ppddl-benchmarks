#! /bin/bash

export PATH=../../../probfd-generators/drive/:$PATH

function make-drv {
   drive -x $2 -y $3 -s $4 \
   > $1.pddl
}

#cmd     pXX  x  y   s
make-drv p01  2  2  75
make-drv p02  3  3 293 
make-drv p03  3  3 286
make-drv p04  3  3  26
make-drv p05  3  3  70
make-drv p06  4  4 534
make-drv p07  5  5 813
make-drv p08  5  5 248
make-drv p09  6  6 597
make-drv p10  6  6 616
make-drv p11  7  7 866
make-drv p12  7  7 694
make-drv p13  8  8 281
make-drv p14  9  9 767
make-drv p15 10 10  78

rm -f generate.sh~
