#!/bin/bash


SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
BACKUP_DIR="$PROJECT_DIR/backups"

echo "Script directory: $SCRIPT_DIR"
echo "Project directory: $PROJECT_DIR"
echo "Backup directory: $BACKUP_DIR"

mkdir -p "$BACKUP_DIR"

choice=0

while [ "$choice" -ne 4 ]

do

    echo "==========================================="
    echo "          BACKUP MANAGEMENT                "
    echo "==========================================="

    echo "1.Create Backup"
    echo "2. List Backups"
    echo "3. Verify Backups"
    echo "4.Return to Main Menu"


    read -p "Enter your choice: " choice


    case "$choice" in

        1)
             echo "Create backup selected."

             read -p "Enter the directory you want to make a backup of: " TARGET_DIR

             SOURCE_DIR="$PROJECT_DIR/$TARGET_DIR"
             if [ -z "$TARGET_DIR" ]; then
                 echo "Cannot create a backup of an empty directory"
             elif [ ! -d "$SOURCE_DIR" ]; then
                 echo "Directory does not exist."
             else

                 timestamp="$(date +%Y-%m-%d-%H-%M-%S)"
                 if tar -czf "$BACKUP_DIR/backup-$TARGET_DIR-$timestamp".tar.gz -C "$PROJECT_DIR" "$TARGET_DIR"; then

                      echo "Backup created successfully"
                 else
                      echo "Backup failed!"
                 fi
             fi
             ;;
        2)
             echo "List Backups selected."
             ;;
        3)
             echo "Verify Backup selected."
             ;;
        4)
             echo "Returning to main menu..."
             break
             ;;
    esac
done


 

