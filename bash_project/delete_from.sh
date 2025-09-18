#! /usr/bin/bash

Dir_Name="$(dirname "$0")"

Dir_Path="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

current_path="$(dirname "$Dir_Path")" 


function delete_all_rows(){
  table_names=$(ls  "$current_path/DBMS/$1")
   echo "choose table you want to delete from it"

   select choice in $table_names; do
      if [[ -n $choice ]]; then
         > "$current_path/DBMS/$1/$choice"
         echo "All rows deleted successfully"
         break 
      else 
         echo "Wrong Choice"
         break
      fi 
      
    done 

}


function delete_specific_rows(){
  table_names=$(ls  "$current_path/DBMS/$1")
  echo "choose table you want to delete from it"

   select choice in $table_names; do
      if [[ -n $choice ]]; then
          read -p "Enter column number you want to filter: " filter_col_num
          read -p  "Enter column value you want to filter: " filter_value
          # save deleted rows in variable to check
          result=$(awk -v col="$filter_col_num" -v val="$filter_value" -F',' '$col == val' "$current_path/DBMS/$1/$choice")
          # remove specifice rows based on filter_value
          awk -v col="$filter_col_num" -v val="$filter_value" -F',' '$col != val' "$current_path/DBMS/$1/$choice" > tmpfile && mv tmpfile "$current_path/DBMS/$1/$choice"
          if [[ -z "$result" ]]; then
             echo "No rows found maybe you enter number of column out of range or wrong value"
          else
             echo "$result"
          fi
         echo "rows deleted successfully"
         break 
      else 
         echo "Wrong Choice" 
         break
      fi 
      
    done 

}









