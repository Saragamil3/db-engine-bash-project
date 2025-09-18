#! /usr/bin/bash


Dir_Name="$(dirname "$0")"

Dir_Path="$(cd "$Dir_Name" && pwd)" 

current_path="$(dirname "$Dir_Path")" 



# sellect all data from a table 
function select_all() {
    table_names=$(ls  "$current_path/DBMS/$1" )

    select choice in $table_names; do
      if [[ -n $choice ]]; then
          echo " values: "
          cat "$current_path/DBMS/$1/${choice}"
          break
      else 
         echo "Wrong Choice"
         break
      fi 
    done 
} 


# sellect all data from a table 
function select_by_col() {
       table_names=$(ls  "$current_path/DBMS/$1")

    select choice in $table_names; do
      if [[ -n $choice ]]; then
          read -p "Enter column number you want to filter: " filter_col_num
          read -p  "Enter column value you want to filter: " filter_value
          result=$(awk -F',' -v col="$filter_col_num" -v val="$filter_value"  '{ if ($col == val) print }' "$current_path/DBMS/$1/$choice")
          if [[ -z "$result" ]]; then
             echo "No rows found maybe you enter not matched data type or number of column out of range"
          else
             echo "$result"
          fi
      break 
      else 
         echo "Wrong Choice"
         break
      fi                                                                                                     
    done 
}



function select_spec_col(){

   table_names=$(ls  "$current_path/DBMS/$1")

   select choice in $table_names; do
      if [[ -n $choice ]]; then
          read -p "Enter column number you want to select: " column_num
          result=$(awk -F',' -v col="$column_num"  '{print $col}' "$current_path/DBMS/$1/$choice")
          if [[ -z "$result" ]]; then
             echo "No rows found maybe you enter number of column out of range"
          else
             echo "$result"
          fi
      break 
      else 
         echo "Wrong Choice"
         break
      fi 
      
    done 
}






