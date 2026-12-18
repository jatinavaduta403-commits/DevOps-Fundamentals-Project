#!/bin/bash
echo "===== SERVER HEALTH CHECK - $(date) ====="
echo -e "\n--- CPU Usage ---"
top -bn1 | grep "Cpu(s)" | awk '{print "CPU Used: " 100 - $8 "%"}'
echo -e "\n--- Memory Usage ---"; free -h
echo -e "\n--- Disk Usage ---"; df -h /
echo -e "\n--- Logged-in Users ---"; who
echo -e "\n--- Running Processes ---"
echo "Total processes: $(ps aux | wc -l)"
ps aux --sort=-%cpu | head -6
echo -e "\n--- Server Uptime ---"; uptime -p
