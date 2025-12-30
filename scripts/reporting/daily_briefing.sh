#!/bin/bash
REPORT_FILE="/home/miano/CyberOps-Command-Center/scripts/reporting/daily_report_$(date +%Y%m%d).txt"
{
echo "== CYBEROPS DAILY BRIEFING =="
echo "Generated: $(date)"
echo "============================="
echo
echo "System Status:"
echo "-----------------------------"
/home/miano/CyberOps-Command-Center/scripts/analysis/security_scan.sh

echo
echo "Network Activity:"
echo "-----------------------------"
echo "Unique IPs in auth logs:"
grep -oE '[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' /home/miano/CyberOps-Command-Center/logs/auth/sample_auth.log | sort | uniq -c

echo
echo "Evidence Collection: "
find /home/miano/CyberOps-Command-Center/evidence/ -type f | wc -l
echo "Evidence files collected"

echo
echo "Recommendations: "
echo "-----------------------------"
echo "1. Review failed login attempts"
echo "2. Check disk usage thresholds"
echo "3. Verify backup integrity"
echo "4. Update firewall rules if needed"
} > $REPORT_FILE
echo "Daily report saved to: $REPORT_FILE"
cat $REPORT_FILE
