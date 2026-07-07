#!/bin/bash
# Log Health Check Script
echo "Starting health check..."
if ping -c 1 8.8.8.8 &> /dev/null; then
    echo "[OK] Network connection stable."
else
    echo "[ERROR] Network unreachable!"
fi
# Check Disk Space
df -h | grep '/dev/sda1'
