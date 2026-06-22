#/bin/bash

LOG_FILE= "classwork_function.log"

# =====================================
#  Q1 DISPLAY FAILED LOGIN ATTEMPTS
# =====================================
 check _failed logins () {
 echo" ===FAILED LOGIN ANALYSIS===
     echo ""
     grep -i "failed password"  $log_file
