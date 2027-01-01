#!/bin/bash


SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
BACKUP_DIR="$PROJECT_DIR/backups"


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
                 echo "You did not enter a directory. Please enter the name of the directory you want to backup."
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
             echo "Here is a list of your backup files: ."

             ls backups/
             ;;
        3)
             echo "Verify Backup selected."
             read -p "Enter backup filename: " BACKUP_NAME

             BACKUP_FILE="$BACKUP_DIR/$BACKUP_NAME"

             if [ -z "$BACKUP_NAME" ]; then
                 echo "Backup filename cannot be empty."
             elif [ ! -f "$BACKUP_FILE" ]; then
                 echo "Backup file does not exist."
             else
                 if tar -tzf "$BACKUP_FILE" > /dev/null; then
                     echo "Backup verification successful!"
                 else
                     echo "Backup verification failed!"
                 fi
             fi



             ;;
        4)
             echo "Returning to main menu..."
             break
             ;;
        *)
             echo "Invalid selection"
             ;;
    esac
done


 

