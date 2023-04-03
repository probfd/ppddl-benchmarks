#! /bin/bash
export PATH=../../../probfd-generators/canadian-nomystery/:$PATH

MPROB=200
XPROB=200

function make-nomys {
   nomystery -l $2 -p $3 -n 2 -z $MPROB -x $XPROB -s $4 --domain-file $1-domain.pddl --problem-file $1-problem.pddl > /dev/null
}

# l=locations, p=packages, s=seed

#cmd       pXX  l  p      s
make-nomys p01  4  5 114760
make-nomys p02  4  5 223535
make-nomys p03  4  5 388999
make-nomys p04  4  5 834765
make-nomys p05  4  5 964115
make-nomys p06  5  4 530360
make-nomys p07  5  4 756926
make-nomys p08  5  4 808550
make-nomys p09  5  4 928032
make-nomys p10  5  4 957521

rm -f generate.sh~

