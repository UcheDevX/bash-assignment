#!/bin/bash

# scripts/user_info.sh
# DevOps Bash Toolkit - User Info Script

LOG_FILE="logs/user_info.log"
mkdir -p "$(dirname "$LOG_FILE")"

echo "=== User Information Script Started ===" | tee -a "$LOG_FILE"

# Prompt user for input
read -p "Enter your name: " name
read -p "Enter your Age: " age
read -p "Enter your Country: " country

# Validate all fields are provided
if [[ -z "$name" || -z "$age" || -z "$country" ]]; then
    echo "Error: All fields are required" | tee -a "$LOG_FILE"
        exit 1
        fi

# Validate age is numeric
if ! [[ "$age" =~ ^[0-9]+$ ]]; then
            echo "Error: Age must be numeric" | tee -a "$LOG_FILE"
                exit 1
                fi

# Determine age category
                if (( age < 18 )); then
                    category="Minor"
                    elif (( age <= 65 )); then
                        category="Adult"
                        else
                            category="Senior"
                            fi

# Create greeting message
                            message="Hello $name From $country! You are an $category."

# Display and save to log
                            echo "$message" | tee -a "$LOG_FILE"
                            echo "User info processed successfully." | tee -a "$LOG_FILE"

                            exit 0
