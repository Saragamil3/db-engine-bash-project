#! /usr/bin//bash

Dir_Name="$(dirname "$0")"

Dir_Path="$(cd "$Dir_Name" && pwd)" 

current_path="$(dirname "$Dir_Path")" 



databases=$(ls -F "$current_path/DBMS" | grep '/' | tr '/' ' ')


select choice in $databases; do
    if [[ -n $choice ]]; then
        rm -r  "$current_path/DBMS/$choice"
        echo " database ${choice} deleted successfully"
        break 
    else
        echo "Wrong Choice"
    fi
done



         