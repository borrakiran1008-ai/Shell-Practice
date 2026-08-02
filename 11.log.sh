#!/bin/bash

USERID=$(id -u)

LOGS_DIR=/home/ec2-user/shell-logs #Create this "shell-logs" separate folder for logs in EC2  
LOGS_FILE="$LOGS_DIR/$0.log" #/home/ec2-user/shell-logs/10-logs.sh.log
# check root access or not 
if [$USERID -ne 0]; then
    echo "Please run this script with root access"
    exit1
fi

#First ARG -->what are you trying to install
#Second ARG --> Exit code

VALIDATE(){

    if [$2 -ne 0]; then
       #echo "Installing MySQL is ...Failed"
        echo "Installing MySQL is ...Failed" | tee -a $LOGS_FILE
        exit 1
    else
        #echo "Installing MySql is .. SUCCESS"
        echo "Installing MySql is .. SUCCESS" |tee -a $LOGS_FILE
    fi

}

#ECHo "I am countinuing...."

#dnf list installed mysql
dnf list installed mysql &>>LOGS_FILE

if [$? -eq 0]; then
    #echo "MySql is already installed....SKIPPING"
    echo "MySql is already installed....SKIPPING" |tee -a $LOGS_FILE
else
    echo "Installing MySQL"
    #dnf install mysql -y
    dnf install mysql -y &>>LOGS_FILE
    VALIDATE MySQL $?
fi 
#dnf list installed ngnix++
dnf list installed ngnix &>>LOGS_FILE

if [$? -eq 0]; then
    #echo "ngnix is already installed....SKIPPING"
    echo "ngnix is already installed....SKIPPING" |tee -a $LOGS_FILE
else
    echo "Installing ngnix"
    dnf install ngnix -y &>>$LOGS_FILE
    VALIDATE ngnix $?
fi 
   