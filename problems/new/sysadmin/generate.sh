#! /bin/bash

export PATH=../../../probfd-generators/sysAdmin-SSP/:$PATH

#usage: generate-SA [options]
#options:
#  -n n, --nodes=n       number of nodes in the loop
#  -l l, --links=l       number of additionnal links
#  -s s, --seed=s        random number generator seed (if not using time)
#  -?     --help         display this help and exit

function make-SA {
    generate-SA -n $2 -l $3 -s $4 \
   2> $1.pddl 1> $1-domain.pddl
}

#cmd    pXX    n    l      s
make-SA p01    3    1  14123
make-SA p02    3    2  40127
make-SA p03    4    3  27051
make-SA p04    4    5  31353
make-SA p05    5    7  40384
make-SA p06    5   11   18445
make-SA p07    6   13  32510
make-SA p08    6   17  10930
make-SA p09    7   19    631
make-SA p10    7   29  32054
make-SA p11    8   31  15373
make-SA p12    8   43  27160
make-SA p13    9   47  34795
make-SA p14    9   61  41334
make-SA p15   10   67  36993
make-SA p16   10   79  36993
make-SA p17   11   83  36993
make-SA p18   11   97  36993
make-SA p19   12  101  36993
make-SA p20   12  127  36993

rm -f generate.sh~
