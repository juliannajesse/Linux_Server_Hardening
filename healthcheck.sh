#!/bin/bash

echo "=================================="
echo "     LINUX SERVER HEALTH CHECK"
echo "=================================="

echo ""
echo "1. DATE AND TIME"
date

echo ""
echo "2. SYSTEM UPTIME"
uptime

echo ""
echo "3. CPU AND MEMORY"
free -h

echo ""
echo "4. DISK USAGE"
df -h /

echo ""
echo "5. NGINX STATUS"
if pgrep nginx > /dev/null
then
    echo "NGINX: RUNNING"
else
    echo "NGINX: STOPPED"
fi

echo ""
echo "6. SSH STATUS"
if pgrep sshd > /dev/null
then
    echo "SSH: RUNNING"
else
    echo "SSH: STOPPED"
fi

echo ""
echo "7. FAILED LOGIN ATTEMPTS"
sudo grep -ic "failed" /var/log/auth.log

echo ""
echo "=================================="
echo "       HEALTH CHECK COMPLETED"
echo "=================================="
