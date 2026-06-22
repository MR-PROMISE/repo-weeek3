#!/bin/bash

LOG_FILE="classwork_function.log"

#function 4:Display total failed attempts

diplay_failed() {

 echo ""
 echo "=== FAILED LOGIN DETAILS ==="
 grep -i  "failed password" $LOG_FILE

 }

echo "IP config"
echo "===FAILED LOGIN DETAILS ==="
