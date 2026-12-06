#!/bin/bash
# Author: Shreyansh Bisht
# Description: Prints a formatted system information report

NAME="Shreyansh Bisht"
ROLL="2601010181"

echo "=================================================="
echo " System Report | $NAME | Roll No: $ROLL | $(date)"
echo "=================================================="
echo
echo "--- CPU ---"
lscpu | grep -E "Model name|^CPU\(s\):"
echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: "$2"  Used: "$3}'
echo
echo "--- Top 3 processes by CPU usage ---"
echo "PID USER %CPU COMMAND"
ps -eo pid,user,%cpu,comm | sort -k3 -nr | head -3
echo
echo "=================================================="
echo "Report generated successfully."
