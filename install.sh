#!/bin/bash

echo "===== VPS STATS ====="
echo

echo "Hostname:"
hostname
echo

echo "OS:"
grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"'
echo

echo "CPU:"
lscpu | grep "Model name" | sed 's/Model name:[[:space:]]*//'
echo

echo "Cores:"
nproc
echo

echo "CPU MHz:"
lscpu | grep "CPU MHz"
echo

echo "RAM:"
free -h
echo

echo "Disk:"
df -h /
echo

echo "Uptime:"
uptime -p
echo

echo "Public IP:"
curl -s ifconfig.me
echo
