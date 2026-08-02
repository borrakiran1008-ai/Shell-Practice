#!/bin/bash

USERID=$(id -u)

LOGS_DIR=/home/ec2-user/shell-logs #Create this "shell-logs" separate folder for logs in EC2  
LOGS_FILE="$LOGS_DIR/$0.log" #/home/ec2-user/shell-logs/10-logs.sh.log

TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

#Colors

R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

# check root access or not 
if [$USERID -ne 0]; then
    echo "Please run this script with root access"
    exit1
fi

#First ARG -->what are you trying to install
#Second ARG --> Exit code

VALIDATE(){
    if [$2 -ne 0]; then
        echo -e "$TIMESTAMP [ERROR] Installing $1 is ...$R Failed" $N | tee -a $LOGS_FILE # need to add -e to enable the colors
        exit 1
    else
        echo -e "$TIMESTAMP [INFO] Installing $1 is .. $G SUCCESS" $N |tee -a $LOGS_FILE
    fi

}

for package in $@
do
    echo "$TIMESTAMP [INFO] Installing $package"
    dnf list installed $package &>> $LOGS_FILE
    if [$? -ne 0]; then
    dnf install $package -y &>> $LOGS_FILE
    VALIDATE "Installing $package" $?
    else
    echo -e "$TIMESTAMP [INFO] $package is already installed....$Y SKIPPING $N" 
    fi 
done   