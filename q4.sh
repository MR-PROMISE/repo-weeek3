#!/bin/bash

logfile="classwork.log"

while true
do
clear
sleep 5
grep "Failed password" "$logfile" #showed failed attempts
sleep 5
done

