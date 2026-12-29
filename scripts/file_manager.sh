#! /bin/bash

choice=0

while [ "$choice" -ne 5 ]
do


echo "=========================================================="
echo "                   FILE MANAGEMENT                        "
echo "=========================================================="

echo "1. Create directory"
echo "2. Create file"
echo "3. Check if file exists"
echo "4. List directory contents"
echo "5. Return to main menu"

read -p "Enter your choice selection: " choice

case "$choice" in

1)
    read -p "Enter directory name: " directory_name


   if [ -z "$directory_name" ]; then
       echo "You did not enter the directory name. Please enter name!"


   elif [ -d "$directory_name" ]; then
        echo "Directory already exists!"

    elif mkdir "$directory_name"; then
        echo "Successfully created directory $directory_name."
    else
        echo "Failed to create directory $directory_name"
    fi
    ;;
2)
    read -p "Enter file name: " file_name

   if [ -z "$file_name" ]; then
       echo "Filename cannot be empty!"

   elif [ -e "$file_name" ]; then
       echo "File already exists!"
   elif touch "$file_name"; then
      echo "File $file_name successfully created"
   else
       echo "Failed to create file $file_name"
   fi

   ;;
3)
    read -p "Enter name of file: " name_of_file

    if [ -z "$name_of_file" ]; then
        echo "Filename cannot be empty!"

    elif [ -f "$name_of_file" ]; then
        echo "File $name_of_file exists!"
    else
        echo "File does not exist"
    fi
    ;;
4)
    echo "Here is what is in your directory: "
    ls -R
    ;;
5)
    echo "Returning to main menu..."

    break
    ;;
*)
    echo "Invalid option please select options from 1-5"
    ;;
esac
done

