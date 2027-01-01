#! /bin/bash


SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

APPLICATION_DIR="$PROJECT_DIR/application"
DEPLOYMENT_DIR="$PROJECT_DIR/deployment"
STAGING_DIR="$DEPLOYMENT_DIR/staging"
PRODUCTION_DIR="$DEPLOYMENT_DIR/production"

LOG_FILE="$PROJECT_DIR/logs/toolkit.log"
mkdir -p "$PROJECT_DIR/logs"

choice=0

while [ "$choice" -ne 5 ]
do

echo "==============================================="
echo "            DEPLOYMENT MODULE                  "
echo "==============================================="


echo "1. Deploy application to staging."
echo "2. Deploy application to production."
echo "3. Check deployment status."
echo "4. View deployment logs."
echo "5. Return to main menu."

read -p "Enter your choice: " choice

case "$choice" in

1)
    echo "Deploy application to staging selected."

    if [ ! -d "$APPLICATION_DIR" ]; then
        echo "Cannot deploy a nonexistent application."
    elif [ -z "$(ls -A "$APPLICATION_DIR")" ]; then
        echo "Application directory exists but is empty."
    else
        mkdir -p "$STAGING_DIR"

         if cp -r "$APPLICATION_DIR/." "$STAGING_DIR/"; then
            echo "Deployed your application to staging successfully!"
            echo "$(date '+%Y-%m-%d %H:%M:%S') - Application deployed to staging successfully." >> "$LOG_FILE"
         else
            echo "Failed to deploy!"
         fi
    fi

    ;;
2)
    echo "Deploy application to production selected."


    if [ ! -d "$STAGING_DIR" ]; then
        echo "Cannot deploy application to production with no staging."
    elif [ -z "$(ls -A "$STAGING_DIR")" ]; then
        echo "Staging directory exists but is empty."
    else
        mkdir -p "$PRODUCTION_DIR"

        if cp -r "$STAGING_DIR/." "$PRODUCTION_DIR/"; then
             echo "Application deployed from staging to production successfully."
             echo "$(date '+%Y-%m-%d %H:%M:%S') - Application deployed to production successfully." >> "$LOG_FILE"
        else
             echo "Failed to deploy to production"
        fi
    fi
    ;;
3)
    echo "Check deployment status selected."

    echo "==============================================="
    echo "             DEPLOYMENT STATUS                 "
    echo "==============================================="

    if [ ! -d "$STAGING_DIR" ]; then
        echo "STAGING: "
        echo "Status: No deployment"
        echo "Reason: Directory does not exist."
    elif [ -n "$(ls -A "$STAGING_DIR")" ]; then
        echo "STAGING: "
        echo "Status: Deployed"
        echo "Location: deployment/staging/"
        echo "Files: Present"
    else
        echo "STAGING: "
        echo "Status: No deployment"
        echo "Reason: Directory is empty"

     fi

    if [ ! -d "$PRODUCTION_DIR" ]; then
        echo "PRODUCTION: "
        echo "Status: No deployment"
        echo "Reason: Directory does not exist.."
    elif [ -n "$(ls -A "$PRODUCTION_DIR")" ]; then
        echo "PRODUCTION: "
        echo "Status: Deployed"
        echo "Location: deployment/production/"
        echo "Files: Present"
    else
        echo "PRODUCTION: "
        echo "Status: Not configured"
        echo "Reason: Directory is empty"
    fi
    ;;
4)
    echo "View deployment logs selected."


    if [ ! -f "$PROJECT_DIR/logs/toolkit.log" ]; then
        echo "The file does not exist."
    elif [ ! -s "$PROJECT_DIR/logs/toolkit.log" ]; then
        echo "There are no logs to display."
    else
        echo ""
        echo ""
        echo "Deployment logs: "
        cat "$PROJECT_DIR/logs/toolkit.log"
    fi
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
