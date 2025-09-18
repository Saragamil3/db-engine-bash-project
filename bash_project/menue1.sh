#! /usr/bin/bash

Dir_Name="$(dirname "$0")"

Dir_Path="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

current_path="$(dirname "$Dir_Path")" 

# create DBMS folder if not found
if [[ ! -d "$current_path/DBMS" ]]; then
    mkdir "$current_path/DBMS"
    echo "DBMS folder created."
else
    echo "DBMS folder already exists, choose from menu"
fi



echo $current_path

select choice in "Create DB" "List DB" "ConnectDB" "Drop DB" "Exit"
do 
    case $REPLY in 
        1)
           source "$Dir_Path/create_db.sh"
        ;;
        2) 
           ls -F "$current_path/DBMS" | grep '/' | tr '/' ' '
          
        ;;
        3)
        select choice in "ConnectDB" "Main List"
        do 
           case $REPLY in 
           1)
              source "$Dir_Path/connect_db.sh" 
           ;;
           2)
             break
           ;;
           esac
        done
        ;;
        4)
           source "$Dir_Path/drop_db.sh"
        ;;
        5)
           break  
        ;;
    esac 
          
done






