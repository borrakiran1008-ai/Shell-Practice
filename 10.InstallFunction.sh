#!/bin/bash

USERID=$(id -u)

# check root access or not 
if [$USERID -ne 0]; then
    echo "Please run this script with root access"
    exit1
fi

#First ARG -->what are you trying to install
#Second ARG --> Exit code

VALIDATE(){

    if [$2 -ne 0]; then
        echo "Installing MySQL is ...Failed"
        exit 1
    else
        echo "Installing MySql is .. SUCCESS"
    fi

}

#ECH"I am countinuing...."

dnf list installed mysql

if [$? -eq 0]; then
    echo "MySql is already installed....SKIPPING"
else
    echo "Installing MySQL"
    dnf install mysql -y
    VALIDATE MySQL $?
fi 

dnf list installed ngnix

if [$? -eq 0]; then
    echo "ngnix is already installed....SKIPPING"
else
    echo "Installing ngnix"
    dnf install ngnix -y
    VALIDATE MySQL $?
fi 
   
 