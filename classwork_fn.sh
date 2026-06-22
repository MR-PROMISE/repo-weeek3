#!/bin/bash

LOG_FILE="classwork_function.log"

# ===============================================
#    Q1:DISPLAY FAILED LOGIN ATTEMPTS
# ==============================================
check_failed_logins() { 
    echo "=== FAILED LOGIN ANALYSIS ==="
    echo ""
   grep -i "Failed password" $LOG_FILE
} 

# =========================================
#    Q2: COUNT FAILED LOGIN ATTEMPTS
# =====================================
count_failed_logins() {
    count=$(grep -c "Failed password" $LOG_FILE)
    echo "Total Failed Login Attempts: $count"
}

#  ==============================================
#    Q3: DISPLAY SUCCESSFUL LOGIN INFO
#  ============================================
show_successful_logins() {
    echo "=== SUCCESSFUL LOGINS ==="
    echo ""
    echo "Acceepted password" $LOG_FILE | awk '{print $9 " from " $11}'
}


# ================================================
#     Q4:Security Status check
# ================================================
security_status() {
    count="=== SECURITY STATUS ==="
    echo  ""
    if [   $count  -gt 10]; then
      echo "WANING: Possible Brute Force Attack Detected"
  else
      echo "System Status: Normal"
    fi
 }

 #=================================================
 # QUESTION  5: Display  Sudo Activity
 #=================================================
 show_sudo_activity()  {
    echo "=== SUDO ACTIVITY==="
    echo ""
    if grep  -q "sudo"  $LOG_FILE; then
        grep "sudo"   $LOG_FILE
      else,
      echo   "No sudo activity found"
     fi

}

#  =================================================
#  EXECUTE ALL FUNCTIONS
#  =================================================
echo ""
echo "========== LOG ANALYSIS REPORT================"
show _failed_logins
echo""
count_failed_logins
echo ""
security_status
echo""
echo "===========END OF REPORT================="

         
