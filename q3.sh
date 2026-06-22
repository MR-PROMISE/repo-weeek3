#!/bin/bash

logfile="classwork.log"

for users in root admin ubuntu
do
count=$(grep "$user" "$logfile" |  wc -l)
 echo "user $user appears $count times"
done
