#! /bin/bash

echo "======================================================="
echo "               SYSTEM INFORMATION                      "
echo "======================================================="



echo "You are: " $(whoami)
echo "Your machine name: " $(hostname)
echo "Your current directory: " $(pwd)
echo "Your Linux kernel information: "$(uname -r)
echo ""
echo "---------------------------------------------"
echo "Your Operating System information: " 
cat /etc/os-release
echo "---------------------------------------------"
echo "Memory Usage: "
free -h
