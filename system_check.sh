#!/bin/bash

# scripts/system_check.sh
# DevOps Bash Toolkit - System Check Script

LOG_DIR="logs"
REPORT_FILE="$LOG_DIR/system_report_$(date +%Y%m%d_%H%M%S).log"
mkdir -p "$LOG_DIR"

echo "=== System Check Report - $(date) ===" | tee -a "$REPORT_FILE"
echo "====================================" | tee -a "$REPORT_FILE"

# Disk usage
echo "Disk Usage:" | tee -a "$REPORT_FILE"
df -h | tee -a "$REPORT_FILE"

# Memory usage
echo -e "\nMemory Usage:" | tee -a "$REPORT_FILE"
free -m | tee -a "$REPORT_FILE"

# CPU / Uptime
echo -e "\nCPU Load & Uptime:" | tee -a "$REPORT_FILE"
uptime | tee -a "$REPORT_FILE"

# Disk usage warning (>80%)
disk_usage=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')
if (( disk_usage > 80 )); then
echo -e "\nWARNING: Disk usage is high (${disk_usage}%) on root filesystem!" | tee -a "$REPORT_FILE"
if

# Total running processes
total_processes=$(ps -e | wc -l)
echo -e "\nTotal running processes: $total_processes" | tee -a "$REPORT_FILE"

# Top 5 memory-consuming processes
   echo -e "\nTop 5 Memory-Consuming Processes:" | tee -a "$REPORT_FILE"
   ps aux --sort=-%mem | head -n 6 | tee -a "$REPORT_FILE"

   echo -e "\nSystem check completed. Report saved to: $REPORT_FILE" | tee -a "$REPORT_FILE"
