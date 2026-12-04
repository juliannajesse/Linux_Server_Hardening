#!/bin/bash

LOG_FILE="/var/log/firewall-monitor.log"

echo "===================================" >> "$LOG_FILE"
echo "Firewall Monitoring Report" >> "$LOG_FILE"
echo "Date: $(date)" >> "$LOG_FILE"

echo "" >> "$LOG_FILE"
echo "UFW STATUS:" >> "$LOG_FILE"
ufw status verbose >> "$LOG_FILE" 2>&1

echo "" >> "$LOG_FILE"
echo "IPTABLES RULES AND PACKET COUNTERS:" >> "$LOG_FILE"
iptables -L -n -v >> "$LOG_FILE" 2>&1

echo "" >> "$LOG_FILE"
echo "FAIL2BAN STATUS:" >> "$LOG_FILE"
fail2ban-client status >> "$LOG_FILE" 2>&1

echo "" >> "$LOG_FILE"
echo "Monitoring completed at $(date)" >> "$LOG_FILE"
echo "===================================" >> "$LOG_FILE"
