#!/bin/bash

NUM1=10
NUM2=30
# try NUM2 = Linux with a string value

SUM = $(($NUM1+$NUM2))

ECHO "SUM IS: $SUM" 

#Arrays

MOVIES=("1 NENUOKKADINE", "RRR", "RUN", "SYE")
#indexing starts from zero.

echo " Movies are:: ${MOVIES[@]} "
echo " First Movie is:: ${MOVIES[0]} "
echo " Second Movie is:: ${MOVIES[1]} "
echo " Third Movie is:: ${MOVIES[2]} "
