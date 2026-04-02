#!/bin/bash

# scripts/file_manager.sh
# Usage: ./file_manager.sh <action> <filename>

LOG_FILE="logs/file_manager.log"
mkdir -p "$(dirname "$LOG_FILE")"

ACTION=$1
FILENAME=$2

if [[ -z "$ACTION" || -z "$FILENAME" ]]; then
   echo "Usage: $0 {create|delete|list|rename} <filename> [newname]"
       echo "Usage: $0 {create|delete|list|rename} <filename> [newname]" | tee -a "$LOG_FILE"
           exit 1
           fi

            case "$ACTION" in
                create)
                        if [[ -f "$FILENAME" ]]; then
                                    echo "Error: File '$FILENAME' already exists. Not overwriting." | tee -a "$LOG_FILE"
                                            else
                                                        touch "$FILENAME"
                                                                    echo "File '$FILENAME' created successfully." | tee -a "$LOG_FILE"
                                                                            fi
                                                                                    ;;
                                                                                        delete)
												if [[ -f "$FILENAME" ]]; then
	  rm "$FILENAME"
	                                                                                                                        echo "File '$FILENAME' deleted successfully." | tee -a "$LOG_FILE"
	                                                                                                                                else
	                                                                                                                                            echo "Error: File '$FILENAME' does not exist." | tee -a "$LOG_FILE"
	                                                                                                                                                    fi
	                                                                                                                                                            ;;
                                                                                                                                                        list)
	                                                                                                                                                                        echo "Files in current directory:" | tee -a "$LOG_FILE"
	                                                                                                                                                                                ls -lh | tee -a "$LOG_FILE"
	                                                                                                                                                                                        ;;
                                                                                                                                                                                     rename)
	                                                                                                                                                                                                    NEWNAME=$3
                                                                                                                                                                                                            if [[ -z "$NEWNAME" ]]; then
	                                                                                                                                                                                                                        echo "Error: New filename not provided." | tee -a "$LOG_FILE"
	                                                                                                                                                                                                                                elif [[ -f "$FILENAME" ]]; then
	                                                                                                                                                                                                                                            mv "$FILENAME" "$NEWNAME"
	                                                                                                                                                                                                                                                        echo "File renamed from '$FILENAME' to '$NEWNAME'." | tee -a "$LOG_FILE"
	                                                                                                                                                                                                                                                                else
	                                                                                                                                                                                                                                                                            echo "Error: File '$FILENAME' does not exist." | tee -a "$LOG_FILE"
	                                                                                                                                                                                                                                                                                    fi
	                                                                                                                                                                                                                                                                                            ;;
                                                                                                                                                                                                                                                                                         *)
	                                                                                                                                                                                                                                                                                                        echo "Invalid action. Use: create, delete, list, or rename" | tee -a "$LOG_FILE"
	                                                                                                                                                                                                                                                                                                                ;;
	                                                                                                                                                                                                                                                                                                                esac
