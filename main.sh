#! /bin/bash

choice=0

while [ "$choice" -ne 6 ]

do

echo "======================================================="
echo "               DEVOPS OPERATION TOOLKIT                "
echo "======================================================="

echo "1. System Information"
echo "2. File Management"
echo "3. Backup Management"
echo "4. Deployment"
echo "5. System Monitoring"
echo "6. Exit"


read -p "Enter your choice: " choice

case "$choice" in
    1)
        echo "System Information module selected."
        ./scripts/system_info.sh
        ;;
    2)
        echo "File Management module selected."
        ./scripts/file_manager.sh
        ;;
    3)
        echo "Backup Management module selected."
        ./scripts/backup.sh
        ;;
    4)
        echo "Deployment module selected."
        ./scripts/deployment.sh
        ;;
    5)
        echo "System Monitoring module selected."
        ./scripts/monitoring.sh
        ;;
    6)
        echo "Exiting DevOps Toolkit."
        break
        ;;
    *)
        echo "Invalid selection."
        ;;
esac

done
