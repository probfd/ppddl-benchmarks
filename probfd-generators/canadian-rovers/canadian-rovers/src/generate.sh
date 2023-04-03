#!/bin/sh

if [ $# -lt 5 ] ; then
    echo "Invalid number of arguments"
    echo "usage: [waypoints] [objectives] [goals] [start] [seed]+"
    exit 1
fi

if ! [ -f "./rovers" ] ;
then
    echo "Generator was not found"
    exit 1
fi

MPROB=200
XPROB=200
LOC=$1
OBJS=$2
GOALS=$3
I=$4

shift
shift
shift
shift

if ! [ -d './base' ] ;
then
    mkdir "base"
fi

while test ${#} -gt 0
do
    ./rovers $1 1 $LOC $OBJS 2 $GOALS 1 1
    mv "domain.pddl" "base/p"$(seq -f "%02g" $I $I)"-domain.pddl"
    mv "problem.pddl" "base/p"$(seq -f "%02g" $I $I)"-problem.pddl"
    I=$((I+1))
    shift
done

