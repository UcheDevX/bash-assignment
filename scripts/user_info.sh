#!/bin/bash

LOG_FILE="../logs/user_info.log"

read -p "Enter your name: " name
read -p "Enter your Age: " age
read -p "Enter your Country: " country

# Validate inputs
if [[ -z "$name" || -z "$age" || -z "$country" ]]; then
 echo "Error: All fields are required" | tee -a "$LOG_FILE"
 exit 1
 fi

#Check if age is numeric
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
# Output message
        message="Hello $name From $country! You are an $category."
           echo "$message" | tee -a "$LOG_FILE"i
