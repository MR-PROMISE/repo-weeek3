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
#     Q4:Security Secu
# =================================================
