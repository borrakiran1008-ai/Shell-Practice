#!/bin/bash

###Special variables####
echo "All variables passed to the script: $@"
echo "Number of Variables passed: $#"
echo "First variable:$1"
echo "script name: $0"
echo "who is running this: $user"
echo "which directory: $PWD"
echo "Home directory: $HOME"
echo "PID of the current script: $$"
sleep 5 &
echo "PID of the background command running just now: $!"
wait $!
echo "Linenumber : $LINENO"
echo "Script executed in $SECONDS seconds"
echo "Random nummer: $RANDOM"
#Learn about exit codes $? (0 - Successs, 1-127 failure)

echo "exit code of previous command: $?"



