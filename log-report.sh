#!/bin/bash
REPORT=~/DevOps-Fundamentals-Project/log-report.txt
{
echo "===== LOG REPORT - $(date) ====="
echo -e "\n--- FAILED LOGIN ATTEMPTS ---"
sudo grep -E "Failed password|Invalid user" /var/log/auth.log | tail -20
echo -e "\n--- SSH LOGIN ACTIVITY ---"
sudo grep "Accepted" /var/log/auth.log | tail -20
echo -e "\n--- SYSTEM ERRORS ---"
sudo journalctl -p err -b --no-pager | tail -20
echo -e "\n--- WARNING MESSAGES ---"
sudo journalctl -p warning -b --no-pager | tail -20
} > "$REPORT"
