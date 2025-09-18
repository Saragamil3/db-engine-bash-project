
#! /usr/bin/bash

Dir_Name="$(dirname "$0")"

Dir_Path="$(cd "$Dir_Name" && pwd)" 

current_path="$(dirname "$Dir_Path")" 


function drop_table() {

    table_names=$(ls  "$current_path/DBMS/$1" )


    select choice in $table_names; do
        if [[ -n $choice ]]; then
            rm   "$current_path/DBMS/$1/$choice"
            rm   "$current_path/DBMS/$1/${choice}_metadata"
            echo " table ${choice} deleted successfully"
            break 
        else
            echo "Wrong Choice"
        fi
    done
}

