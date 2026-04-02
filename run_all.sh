#!/bin/bash

# scripts/run_all.sh
# DevOps Bash Toolkit - Main Runner (Bonus)

set -euo pipefail

LOG_FILE="logs/app.log"
mkdir -p "$(dirname "$LOG_FILE")"

echo "=== DevOps Bash Toolkit Started - $(date) ===" | tee -a "$LOG_FILE"

# Function to run a script safely
run_script() {
    local script="$1"
echo "Running: $script" | tee -a "$LOG_FILE"
if [[ -x "scripts/$script" ]]; then
 "scripts/$script" | tee -a "$LOG_FILE"
  echo "Completed: $script" | tee -a "$LOG_FILE"
      else
 echo "Error: scripts/$script not found or not executable" | tee -a "$LOG_FILE"
  fi
  echo "----------------------------------------" | tee -a "$LOG_FILE"
      }

        while true; do
               echo ""
               echo "DevOps Bash Toolkit Menu"
               echo "========================"
               echo "1. Run all scripts"
               echo "2. System check"
               echo "3. Backup"
               echo "4. Exit"
               echo ""
                 read -p "Enter your choice (1-4): " choice

                                         case $choice in
                                               1)
                             echo "Running all core scripts..." | tee -a "$LOG_FILE"
                                    run_script "user_info.sh"
                                    run_script "system_check.sh"                                                                                                                                                run_script "file_manager.sh"   # Note: file_manager needs arguments, so it may show usage
                                        run_script "backup.sh"         # Note: backup needs directory argument
                                         echo "All core scripts executed." | tee -a "$LOG_FILE"
                                                         ;;
                                                                                 2)
	                                          run_script "system_check.sh"
	                                                                ;;
                                                                                                                                                                                                                     3)
	                                                                                                                                                                                                                                        read -p "Enter directory to backup (e.g. . or /home/user/docs): " dir
	                                                                                                                                                                                                                                                    if [[ -d "$dir" ]]; then
	                                                                                                                                                                                                                                                                    backup.sh "$dir" | tee -a "$LOG_FILE"
	                                                                                                                                                                                                                                                                                else
	                                                                                                                                                                                                                                                echo "Error: Directory '$dir' does not exist." | tee -a "$LOG_FILE"
	                                                                                                                                                                                                                                                                                                            fi
	                                                                                                                                                                                                                                                                                                                        ;;
                                                                                                                                                                                                                                                                                           4)                                                                                                                                                                                                                                                                                                                                               echo "Exiting DevOps Bash Toolkit. Goodbye!" | tee -a "$LOG_FILE"
	                                                                                                                                                                             exit 0
	                                                                                                                                                                                                                                                                                                                                                                    ;;
                                                                                                                                                                                                                                                                                                                                                                     *)
	                                                                                                                                                                                                                                                                                                                                                                                        echo "Invalid choice. Please select 1-4." | tee -a "$LOG_FILE"
	                                                                                                                                                                                                                                                                                                                                                                                                    ;;
	                                                                                                                                                                                                                                                                                                                                                                                                        esac
	                                                                                                                                                                                                                                                                                                                                                                                                        done
