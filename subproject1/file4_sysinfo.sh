#!/bin/bash

REPORT=~/os_project/subproject1/system_report.txt

echo "System Report" > "$REPORT"

echo "= User =" >> "$REPORT"
whoami >> "$REPORT"

echo "= Date and time =" >> "$REPORT"
date >> "$REPORT"

echo "= Hostname =" >> "$REPORT"
hostname >> "$REPORT"

echo "= Current directory =" >> "$REPORT"
pwd >> "$REPORT"

echo "= Disk usage =" >> "$REPORT"
df -h >> "$REPORT"

echo "= Memory usage =" >> "$REPORT"
free -h >> "$REPORT"

echo "= Top 5 processes by memory =" >> "$REPORT"
ps aux --sort=-%mem | head -n 6 >> "$REPORT"

echo "= Uptime =" >> "$REPORT"
uptime >> "$REPORT"

cat "$REPORT"
