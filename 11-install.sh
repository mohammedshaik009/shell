#!/bin/bash

USER_ID=$(id -u)
# check root user or not
if [ $USER_ID -ne 0 ]; then
    echo "please run this script with root access"
    exit 1
fi

dnf list installed mysql
    if [ $? -eq 0 ]; then
        echo "mysql is already installed ...SKIPPING"
    else
        echo "installing mysql"
        dnf install mysql -y
        if [ $? -ne 0 ]; then
            echo "mysql is ...FAILED"
        else
            echo "mysql is ...SUCCESS"
        fi
    fi
