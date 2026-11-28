#!/bin/bash

AMI_ID="ami-0055977a6e828a4f4"
ZONE_ID="Z094419812INLUKCNAQ42"
DOMAIN_NAME="nazeer.shop"
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

### VALIDATTION ###
if [ $# -lt 2 ]; then
    echo -e "ERROR:: $R at least two parameters passed $N"
    echo -e "USAGE:: $0 [create/delete] [instance1,instance2 ....]"
    exit 1
fi

ACTION=$1
shift #first argument will be removed

if [ "$ACTION" != create ] && [ "$ACTION" != delete ]; then
    echo -e "ERROR::$R first argument must be either create or delete $N"
    echo -e "USAGE:: $0 [create/delete] [instance1,instance2 ....]"
    exit 1
fi
