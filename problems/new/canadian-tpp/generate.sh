#! /bin/bash
export PATH=../../../probfd-generators/canadian-tpp/:$PATH

MPROB=200
XPROB=200

function make-tpp {
   tpp -m $2 -g $3 -e 2 --mce 1 --xce 25 --mcg 1 --xcg 25 -s $4 --domain-file $1-domain.pddl --problem-file $1-problem.pddl > /dev/null #--budget-file $1-problem.budget
}

# m=markets, g=goods, s=seed

#cmd     pXX  m  g      s
make-tpp p01  4  4 163881
make-tpp p02  4  4 197122
make-tpp p03  4  4 231218
make-tpp p04  4  4 315981
make-tpp p05  4  4 319860
make-tpp p06  4  4 359314
make-tpp p07  4  4 363164
make-tpp p08  4  4 487533
make-tpp p09  4  4 546889
make-tpp p10  4  4 975098

rm -f generate.sh~ problem.budget

