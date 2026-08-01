#!/bin/bash


#Howmany ways you can provide the values to the variables(Check)
#1. Hardcoded values, Variable = value, passing as command line argument
# while running sh filename.sh <value1> <value2> <value3> ...etc

PERSON1=%1
PERSON2=%2

echo "$PERSON1: Hi %2"
echo "$PERSON2: Hi %1"
echo "$PERSON1: I am serious on you %2"
echo "$PERSON2: For the damage we are waiting for compensation"


#We con't pass the confidencial values throught Command line arguments, from the history others know the values which we have passed.