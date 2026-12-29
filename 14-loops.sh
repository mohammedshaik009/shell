#!/bin/bash

# for number in {1..100}
# do
#     echo "number is $number"
# done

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
    echo -e "$TIMESTAMP [ERROR] $R please run this script with root access $N" | tee -a $LOGS_FILE
    exit 1
fi

VALIDATE(){
    if [ $2 -ne 0 ]; then
        echo -e "$TIMESTAMP [ERROR] $1 is ...$R FAILED $N" | tee -a $LOGS_FILE
        exit 1
    else
        echo -e "$TIMESTAMP [INFO] $1 is ...$G SUCCESS $N" | tee -a $LOGS_FILE
    fi    
}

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
