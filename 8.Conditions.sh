#!/bin/bash

NUMBER=$1

#gt - grather than
#lt - less than
#eq - equal
#ne - not equal
#ge - greater than or equal
#le - less than or equal

#if  $[ $NUMBER -ge 20];then
#    echo "Given number $NUMBER is gather than or equal to 20"
if  $[ $NUMBER -gt 20];then
    echo "Given number $NUMBER is gather than 20"
elif  $[ $NUMBER -eq 20];then
    echo "Given number $NUMBER is equal than 20"
else
    echo "Given Number $NUMBER is less tha 20"    
fi
