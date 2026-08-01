#!/bin/bash


#To pass the confidential values to the script


echo "Please enter your user name::"
read USERNAME
# Here USERNAME is variable, what ever you enter in terminal stores in this variable 

echo "user name is $USERNAME"

echo "Please enter your password::"
read -s PASSWORD
# know about -s = -s referse silent

echo "password is: $PASSWORD"