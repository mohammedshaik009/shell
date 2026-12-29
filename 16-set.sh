#!/bin/bash

set -e 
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
trap 'echo "error at $LINENO", "command: $BASH_COMMAND"' ERR 

USER_ID=$(id -u)
#check root user or not
if [ $USER_ID -ne 0 ]; then
    echo -e "$TIMESTAMP [ERROR] $R please run this script with root access $N" | tee -a $LOGS_FILE
    exit 1
fi


for package in $@
do
    dnf list installed $package &>> $LOGS_FILE
    if [ $? -ne 0 ]; then
        echo "installing $package"
        dnf install $package -y &>> $LOGS_FILE
        VALIDATE "installing $package" $?
    else
        echo -e "$TIMESTAMP [INFO] $package is already installed ...$Y SKIPPING $N"
    fi
done
