#!/bin/bash 

echo "SOC Lab - Threat Detection"
echo "Scan Date: $(date)"
echo "---------------------------------"

if ! logs=$(journalctl --since "48 hours ago" --no-pager); then
   echo "ERROR: Unable to read logs"
   exit 1
fi

failures=$(echo "$logs" | grep -Ei "authentication failure|incorrect passoword")

if [ -n "$failures" ]; then 
   echo "Alert: Authentication failures detected!"
   echo "$failures"
else
   echo "No authentication failures detected."
fi
