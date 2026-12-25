#!/bin/bash

NUMBER=$1

# -gt -> greater than
# -ge -> greater than or equal
# -ne -> not equal
# -eq -> equal
# -lt -> less than
# -le -> less than or equal

if [ $NUMBER -gt 20 ]; then
    echo "number $NUMBER is greater than 20"
elif [ $NUMBER -eq 20 ]; then
    echo "number $NUMBER is equal to 20"
else
    echo "number $NUMBER is less than 20"
fi



