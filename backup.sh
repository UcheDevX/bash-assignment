#!/bin/bash

# scripts/backup.sh
# Usage: ./backup.sh <directory>

DIR=$1
BACKUP_DIR="backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

mkdir -p "$BACKUP_DIR"
LOG_FILE="logs/backup.log"
mkdir -p "$(dirname "$LOG_FILE")"

if [[ -z "$DIR" ]]; then
    echo "Usage: $0 <directory_to_backup>" | tee -a "$LOG_FILE"
        exit 1
        fi

  if [[ ! -d "$DIR" ]]; then
     echo "Error: Directory '$DIR' does not exist." | tee -a "$LOG_FILE"
               exit 1
                fi

                echo "Creating backup of '$DIR'..." | tee -a "$LOG_FILE"
                tar -czf "$BACKUP_FILE" "$DIR"

                if [[ $? -eq 0 ]]; then
                    echo "Backup created successfully: $BACKUP_FILE" | tee -a "$LOG_FILE"
                    else
                        echo "Error: Backup failed." | tee -a "$LOG_FILE"
                            exit 1
                            fi

                            # Keep only last 5 backups
                            cd "$BACKUP_DIR" || exit
                            ls -t *.tar.gz | tail -n +6 | xargs -I {} rm -- {}
                            echo "Old backups cleaned (keeping last 5)." | tee -a "../$LOG_FILE"
