#!/bin/sh

if [ $# -lt 4 ] ; then
    echo "Invalid number of arguments"
    echo "usage: locations packages start [seed]+"
    exit 1
fi

if ! [ -f "./nomystery" ] ;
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
    ./nomystery -l $LOC -p $PACK -n $N -z $MPROB -x $XPROB -s $1 > "base/p"$(seq -f "%02g" $I $I)"-problem.budget"
    mv "domain.pddl" "base/p"$(seq -f "%02g" $I $I)"-domain.pddl"
    mv "problem.pddl" "base/p"$(seq -f "%02g" $I $I)"-problem.pddl"
    I=$((I+1))
    shift
done

