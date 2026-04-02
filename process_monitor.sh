#!/bin/bash

# scripts/process_monitor.sh
# DevOps Bash Toolkit - Process Monitor (Bonus)

LOG_FILE="logs/process_monitor.log"
mkdir -p "$(dirname "$LOG_FILE")"

PROCESS_NAME=$1

if [[ -z "$PROCESS_NAME" ]]; then
    echo "Usage: $0 <process_name>"
        echo "Usage: $0 <process_name>" | tee -a "$LOG_FILE"
            exit 1
            fi

            echo "=== Process Monitor: $PROCESS_NAME - $(date) ===" | tee -a "$LOG_FILE"

# Check if process is running
            if pgrep -x "$PROCESS_NAME" > /dev/null; then
                STATUS="Running"
                    echo "$PROCESS_NAME is Running" | tee -a "$LOG_FILE"
                    else
                        STATUS="Stopped"
                            echo "$PROCESS_NAME is Stopped" | tee -a "$LOG_FILE"
                                
# Simulate restart (or attempt real restart if you have permissions)
                                        echo "Attempting to restart $PROCESS_NAME..." | tee -a "$LOG_FILE"
# Real restart example (commented - uncomment if you have sudo/systemd):
# systemctl restart "$PROCESS_NAME" 2>/dev/null || echo "Simulated restart for $PROCESS_NAME"
                                                    echo "Simulated restart completed for $PROCESS_NAME" | tee -a "$LOG_FILE"
                                                        STATUS="Restarted"
                                                        fi

                                                        echo "Final Status: $STATUS" | tee -a "$LOG_FILE"
                                                        echo "Process monitoring completed." | tee -a "$LOG_FILE"

                                                        exit 0
