#!/bin/sh

if [ $# -lt 4 ] ; then
    echo "Invalid number of arguments"
    echo "usage: [markets] [goods] [start] [seed]+"
    exit 1
fi

if ! [ -f "./tpp" ] ;
then
    echo "Generator was not found"
    exit 1
fi

MPROB=200
XPROB=200
N=2
LOC=$1
PACK=$2
I=$3

shift
shift
shift

if ! [ -d './base' ] ;
then
    mkdir "base"
fi

while test ${#} -gt 0
do
    ./tpp -m $LOC -g $PACK -e $N --mce 1 --xce 25 --mcg 1 --xcg 25 -s $1
    mv "domain.pddl" "base/p"$(seq -f "%02g" $I $I)"-domain.pddl"
    mv "problem.pddl" "base/p"$(seq -f "%02g" $I $I)"-problem.pddl"
    mv "problem.budget" "base/p"$(seq -f "%02g" $I $I)"-problem.budget"
    I=$((I+1))
    shift
done

