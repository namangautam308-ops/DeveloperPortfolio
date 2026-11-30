#!/bin/bash
# Author: <Naman>
echo "=============================================="
echo " Name: <Your Naman> | Roll No: <2601730266> | Date: $(date)"
echo "=============================================="
echo "CPU Model : $(lscpu | awk -F: '/Model name/ {gsub(/^ +/,"",$2); print $2}')"
echo "CPU Cores : $(nproc)"
echo "Memory    : $(free -h | awk '/^Mem:/ {print "Total="$2", Used="$3}')"
echo "Top 3 processes by CPU:"
ps aux | sort -nrk 3 | head -3 | awk '{print "  PID "$2"  CPU% "$3"  "$11}'
echo "=============================================="
echo "Report generated successfully."
