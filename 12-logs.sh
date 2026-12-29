#!/bin/bash

LOGS_FOLDER=/var/log/roboshop
sudo mkdir -p $LOGS_FOLDER
sudo chown -R ec2-user:ec2-user $LOGS_FOLDER
sudo chmod -R 755 $LOGS_FOLDER
LOGS_FILE="$LOGS_FOLDER/$0.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

USER_ID=$(id -u)
#check root user or not
if [ $USER_ID -ne 0 ]; then
    echo "please run this script with root access"
    exit 1
fi

VALIDATE(){
    if [ $2 -ne 0 ]; then
        echo "$1 is ...FAILED"
        exit 1
    else
        echo "$1 is ...SUCCESS"
    fi    
}

dnf list installed mysql &>> $LOGS_FILE
if [ $? -eq 0 ]; then
    echo "mysql is already installed ...SKIPPING"
else
    echo "installing mysql"
    dnf install mysql -y &>> $LOGS_FILE
    VALIDATE mysql $?
fi

dnf list installed nginx &>> $LOGS_FILE
if [ $? -eq 0 ]; then
    echo "nginx is already installed ...SKIPPING"
else
    echo "installing nginx"
    dnf install nginx -y &>> $LOGS_FILE
    VALIDATE nginx $?
fi