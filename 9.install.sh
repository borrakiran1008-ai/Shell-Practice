#!/bin/bash

USERID=$(id -u)

# check root access or not 
if [$USERID -ne 0]; then
    echo "Please run this script with root access"
    exit1
fi

#echo "I am continuing..."

dnf list installed mysql

if [$? -eq 0]; then
    echo "MySql is already installed....SKIPPING"
else
    echo "Installing MySQL"
    dnf install mysql -y 

    if [$? -ne 0]; then
        echo "Installing MySQL is ...Failed"
        exit 1
    else
        echo "Installing MySql is .. SUCCESS"
    fi
fi


#When there is a repeted code we need to go for the functions: 