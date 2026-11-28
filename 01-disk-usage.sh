#!/bin/bash

DISK_USAGE=$(df -HT | grep -v Filesystem)
USAGE_THRESHOLD=10
SERVER_IP=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)

while IFS= read -r line
do
    USAGE=$(echo $line | cut -d "%" -f1 | awk '{print $6F'})
    PARTITION=$(echo $line | awk '{print $7'})
    if [ $USAGE -gt $USAGE_THRESHOLD ]; then
        MESSAGE+="High disk usage on $PARTITION: $USAGE <br>"
    fi

done <<< "$DISK_USAGE"

echo -e "$MESSAGE"

sh mail.sh "DevOps Team" "high disk usage" "$MESSAGE" "$SERVER_IP" "high disk usage alert" "mohammedshaik009@gmail.com"
