#!/bin/bash

logfile="classwork.log"

echo "Enter an Ip address to search"
read ip

if grep -q "$ "$logfile"
then
 echo "ip found"
else
 echo "ip not found"
fi
