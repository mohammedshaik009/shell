#!/bin/bash

echo "all variables passed to this script:$@"
echo "number of variables passed:$#"
echo "first variable:$1"
echo "pid of the script:$$"
echo "pwd of the script:$PWD"
echo "name of the script:$0"
echo "who is running this script:$USER"
echo "directory of the script: $HOME"
sleep 10 &
wait $!
echo "pid of the background command running just now:$!"
echo "line number of the script:$LINENO"
echo "random number of the script:$RANDOM"
echo "exit code of the previous command:$?"
echo "script executed in seconds:$SECONDS"
