#! /bin/bash


choice=0

while [ "$choice" -ne 5 ]
do

echo "=================================================="
echo "              SYSTEM MONITORING                   "
echo "=================================================="



echo "1. View CPU and system load"
echo "2. View memory usage"
echo "3. View disk usage"
echo "4. View running processes"
echo "5. Return to main menu"

read -p "Enter your choice: " choice



case "$choice" in

1)
    echo "View CPU and system load selected"
    echo ""
    echo ""
    echo "Your current system uptime: "
    uptime
    ;;
2)
    echo "View memory usage selected"
    echo ""
    echo ""
    echo "Memory usage on your machine: "
    free -h
    ;;
3)
    echo "View disk space selected"
    echo ""
    echo ""
    echo "Disk space on your machine: "
    df -h
    ;;
4)
    echo "View running processes selected"
    echo ""
    echo ""
    echo "Processes running on your machine: "
    ps aux
    ;;
5)
    echo "Returning to main menu..."
    break
    ;;
*)
    echo "Invalid selection"
    ;;

esac

done

