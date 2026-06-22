 #!/bin/bash

LOG_FILE="classwork_function.log"

# Function 1: Display Header
print_header() {
 echo "================================"
  echo "     FAILED LOGINS REPORT       "
  echo "================================"
}

# Function 2 & 3: Count failed logins
count_failed_logins() {
  echo ""
  echo "=== FAILED LOGIN COUNT ==="
  failed_count=$(grep -c "Failed password" "$LOG_FILE")
  echo "Total Failed Attempts: $failed_count"
}

# Function 4: Display total failed attempts
 display_failed() {
  echo ""
  echo "=== FAILED LOGIN DETAILS ==="
  grep "Failed password" "$LOG_FILE"
}

# Function 5: Successful logins with username and IP
check_successful_logins() {
  echo ""
  echo "=== SUCCESSFUL LOGINS ==="
  grep "Accepted password" "$LOG_FILE" \
  | awk '{print "User:", $9, "| IP:", $11}'
}

# Function 6 & 7: Brute force detection
detect_brute_force() {
  echo ""
  echo "=== BRUTE FORCE DETECTION ==="
  failed_count=$(grep -c "Failed password" "$LOG_FILE")

  if [ "$failed_count" -lt 15 ]; then
    echo "STATUS: NORMAL - Failed attempts: $failed_count"
  else
    echo "WARNING: BRUTE FORCE DETECTED - $failed_count attempts!"
  fi
}

# === Main Program ===
print_header
count_failed_logins
display_failed
check_successful_logins
detect_brute_force

echo ""
echo "================================"
echo "   Audit Complete. Stay Secure. "
echo "================================"
