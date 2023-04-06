#! /bin/bash

export PATH=../../../probfd-generators/random/:$PATH

function make-random {
    cd ../../../probfd-generators/random/ &&
    ./gen.py -i $2 -a $3 -s $4 -d $5 -e $6 -h $7 -n $8 -p $9 -r ${10} -m ${11} -z ${12} --domain-file foo-$1.pddl --problem-file foo-$1-domain.pddl > /dev/null &&
    mv foo-$1.pddl foo-$1-domain.pddl ../../problems/new/random/ &&
    cd ../../problems/new/random/
}

# various parameters are involved
# -i number of initial facts
# -a number of prob actions
# -s number of predicates
# -r random walk length
# -t max predicate arity
# -c max action arity
# -p number of effects in the probability construct
# -e number of effects
# -d number of precondition
# -n probability of negating preconditions
# -m probability of negating effects
# -h probability of cutoff random walk path probability

#cmd        pXX  i a s d e    h n p   r  m seed
make-random p01 20 5 5 3 5 0.05 0 6 100 50  862
make-random p02 20 5 5 3 5 0.05 0 6 100 50   51
make-random p03 20 5 5 3 5 0.05 0 6 100 50  539
make-random p04 20 5 5 3 5 0.05 0 6 100 50  256
make-random p05 20 5 5 3 5 0.05 0 6 100 50   36
make-random p06 20 5 5 3 5 0.05 0 6 100 50  598
make-random p07 20 5 5 3 5 0.05 0 6 100 50  832
make-random p08 20 5 5 3 5 0.05 0 6 100 50  719
make-random p09 20 5 5 3 5 0.05 0 6 100 50   99
make-random p10 20 5 5 3 5 0.05 0 6 100 50  180
make-random p11 20 5 5 3 5 0.05 0 6 100 50  575
make-random p12 20 5 5 3 5 0.05 0 6 100 50  832
make-random p13 20 5 5 3 5 0.05 0 6 100 50  825
make-random p14 20 5 5 3 5 0.05 0 6 100 50 1000
make-random p15 20 5 5 3 5 0.05 0 6 100 50  860
make-random p16 20 5 5 3 5 0.05 0 6 100 50  273
make-random p17 20 5 5 3 5 0.05 0 6 100 50  771
make-random p18 20 5 5 3 5 0.05 0 6 100 50  427
make-random p19 20 5 5 3 5 0.05 0 6 100 50  975
make-random p20 20 5 5 3 5 0.05 0 6 100 50   34

rm -f generate.sh~