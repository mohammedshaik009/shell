#!/bin/bash

TO_TEAM=$1
ALERT_TYPE=$2
MESSAGE=$3
SERVER_IP=$4
SUBJECT=$5
TO_ADDRESS=$6

FINAL_MESSAGE=$(echo $MESSAGE | sed 's/[.[\\*^$/]/\\&/g')
FINAL_BODY=$(sed -e "s/TO_TEAM/$TO_TEAM/g" -e "s/ALERT_TYPE/$ALERT_TYPE/g" -e "s/MESSAGE/$$FINAL_MESSAGE/g" -e "s/SERVER_IP/$SERVER_IP/g" template.html)

{
echo "To: $TO_ADDRESS"
echo "Subject: $SUBJECT"
echo "Content-Type: text/html"
echo ""
echo "$FINAL_BODY"
} | msmtp "$TO_ADDRESS"
