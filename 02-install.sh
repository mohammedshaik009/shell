#!/bin/bash

AMI_ID="ami-0055977a6e828a4f4"
ZONE_ID="Z094419812INLUKCNAQ42"
DOMAIN_NAME="nazeer.shop"

for instance in $@
do

    echo "launching instance: $instance"

    INSTANCE_ID=$(aws ec2 run-instances \
    --image-id $AMI_ID  \
    --instance-type t3.micro \
    --count 1 \
    --security-group-ids roboshop-common roboshop-$instance \
    --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=roboshop-$instance}]" \
    --query 'Instances[0].InstanceId' \
    --output text)

    echo "INSTANCE_ID:$INSTANCE_ID"

    if [ $instance == frontend ]; then      
        IP=$(aws ec2 describe-instances \
        --instance-ids $INSTANCE_ID \
        --query 'Reservations[*].Instances[*].PublicIpAddress' \
        --output text)

        ROUTE_53=$DOMAIN_NAME
    else
          IP=$(aws ec2 describe-instances \
        --instance-ids $INSTANCE_ID \
        --query 'Reservations[*].Instances[*].PrivateIpAddress' \
        --output text)
        ROUTE_53=$instance.$DOMAIN_NAME
    fi

    ### R53 RECORD_UPDATE ###
    aws route53 change-resource-record-sets \
        --hosted-zone-id $ZONE_ID \
        --change-batch ' 
                            {
                        "Comment": "Update A record IP address",
                        "Changes": [
                        {
                        "Action": "UPSERT",
                        "ResourceRecordSet": {
                            "Name": "'$ROUTE_53'",
                            "Type": "A",
                            "TTL": 1,
                            "ResourceRecords": [
                            {
                                "Value": "'$IP'"
                            }
                        ]
                    }
                }
            ]
        }
    '
done

     
