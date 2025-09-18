#! /usr/bin/bash


Dir_Name="$(dirname "$0")"

Dir_Path="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

current_path="$(dirname "$Dir_Path")" 

 

function inert_in_table() {

    table_names=$(ls  "$current_path/DBMS/$1" )
    #array
   #values=()

    select choice in $table_names; do
        #check user choose table name or not 
        if [[ -n $choice ]]; then
            col_names=($(awk '{print $1}' "$current_path/DBMS/$1/${choice}_metadata"))

            #array to store values of columns 
            values=()

            # loop on columns name to read values from user 
            for col in "${col_names[@]}"; do
                read -p "Enter value for column $col: " value
                # for id column 
                if [[ "$col" == *id* ]]; then
                    # not null
                    if [[  -z "$value" ]]; then
                        echo "id cannot be empty, try again "
                        break
                    else
                        # unique
                        if cut -d',' -f1 "$current_path/DBMS/$1/${choice}" | grep -q "^$value$"; then
                            echo "id value already exists, try again and enter a unique value"
                            break 
                        fi 
                    fi
                 fi    
                
                values+=("$value")
            done 
            # merge all values in one row and seperate etween them using comma ,then insert row in the file 
            row=$(IFS=, ; echo "${values[*]}")  
            echo "$row" >> "$current_path/DBMS/$1/${choice}" 
            break
        else
            echo "Wrong Choice"
        fi
    done
}


