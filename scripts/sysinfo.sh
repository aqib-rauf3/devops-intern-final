#!/bin/bash
# sysinfo.sh - Prints basic system information

echo "===== System Info ====="
echo "Current user: $(whoami)"
echo "Current date: $(date)"
echo ""
echo "Disk usage:"
df -h
