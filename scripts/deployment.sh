#! /bin/bash


SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

APPLICATION_DIR="$PROJECT_DIR/application"
DEPLOYMENT_DIR="$PROJECT_DIR/deployment"
STAGING_DIR="$DEPLOYMENT_DIR/staging"
PRODUCTION_DIR="$DEPLOYMENT_DIR/production"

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

        if cp -r "$STAGING_DIR/." "$PRODUCTION_DIR"; then
             echo "Application deployed from staging to production successfully."
        else
             echo "Failed to deploy to production"
        fi
    fi
    ;;
3)
    echo "Check deployment status selected."
    ;;
4)
    echo "View deployment logs selected."
    ;;
5)
    echo "Returning to main menu..."
    break
    ;;
esac
done
