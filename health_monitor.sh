#!/bin/bash

LOGFILE="$HOME/projects/system-health-monitor/health_report.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "========================================" >> $LOGFILE
echo "  System Health Report: $DATE" >> $LOGFILE
echo "========================================" >> $LOGFILE

echo "" >> $LOGFILE
echo "--- Hostname ---" >> $LOGFILE
hostname >> $LOGFILE

echo "" >> $LOGFILE
echo "--- Uptime ---" >> $LOGFILE
uptime >> $LOGFILE

echo "" >> $LOGFILE
echo "--- CPU Load ---" >> $LOGFILE
top -bn1 | grep "Cpu(s)" >> $LOGFILE

echo "" >> $LOGFILE
echo "--- Memory Usage ---" >> $LOGFILE
free -h >> $LOGFILE

echo "" >> $LOGFILE
echo "--- Disk Usage ---" >> $LOGFILE
df -h >> $LOGFILE

echo "" >> $LOGFILE
echo "--- Failed Services ---" >> $LOGFILE
systemctl --failed >> $LOGFILE

echo "" >> $LOGFILE
echo "========================================" >> $LOGFILE

echo "[DONE] Report saved to $LOGFILE"
