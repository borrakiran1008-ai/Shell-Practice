#!/bin/bash

set -e

USERID=$(id -u)

LOGS_DIR=/home/ec2-user/shell-logs #Create this "shell-logs" separate folder for logs in EC2  
LOGS_FILE="$LOGS_DIR/$0.log" #/home/ec2-user/shell-logs/10-logs.sh.log

TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

#Colors

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

trap 'echo "error at $LINENO", command: $BASH_COMMAND"' ERR

# check root access or not 
if [$USERID -ne 0]; then
    echo "Please run this script with root access"
    exit1
fi


for package in $@
do
    echo "$TIMESTAMP [INFO] Installing $package"
    dnf list installed $package &>> $LOGS_FILE
    if [$? -ne 0]; then
        dnf install $package -y &>> $LOGS_FILE
    else
        echo -e "$TIMESTAMP [INFO] $package is already installed....$Y SKIPPING $N" 
    fi 
done   


# We can use set -e and trap command in combination to figre of the unexpected errors