#!/bin/bash
echo "== Quick Security Assessment =="
echo "Scan date: $(date)"
echo
echo "1. Checking for world-writable files: "
find /home/miano/CyberOps-Command-Center -type f -perm 002 2>/dev/null
echo
echo "2. Checking listening ports: "
ss -tunl | grep LISTEN
echo
echo "3. Checking recent auth failures: "
grep "Failed" /home/miano/CyberOps-Command-Center/logs/auth/sample_auth.log | tail -5
echo
echo "4. Checking disk usage: "
df -h | grep -v tpmfs
echo
echo "Assessment Complete!!"
