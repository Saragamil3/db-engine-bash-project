
#! /usr/bin/bash


Dir_Name="$(dirname "$0")"

Dir_Path="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

current_path="$(dirname "$Dir_Path")" 


function update_rows(){
  table_names=$(ls  "$current_path/DBMS/$1")
  echo "choose table you want to update"

   select choice in $table_names; do
      if [[ -n $choice ]]; then
          # Read values from user 
           read -p  "Enter column number you want to update: " update_col
          read -p  "Enter column value you want to update: " update_value
          read -p "Enter column number you want to filter: " filter_col_num
          read -p  "Enter column value you want to filter: " filter_value
          
          # update specifice rows based on filter_value
                awk -v filter_col="$filter_col_num" \
                -v filter_val="$filter_value" \
                -v target_col="$update_col" \
                -v new_val="$update_value" \
                -F',' 'BEGIN{OFS=","}
                  {if ($filter_col == filter_val) { $target_col = new_val }   print }' "$current_path/DBMS/$1/$choice" > tmpfile && mv tmpfile "$current_path/DBMS/$1/$choice"

                 # save updated rows in variable to check

                updated_rows=$(awk -v filter_col="$filter_col_num" \
                -v filter_val="$filter_value" \
                -v target_col="$update_col" \
                -v new_val="$update_value" \
                -F',' 'BEGIN{OFS=","} {if ($filter_col == filter_val) { $target_col = new_val;  print }}' "$current_path/DBMS/$1/$choice" ) 

          if [[ -z "$updated_rows" ]]; then
             echo "No rows found maybe you enter number of column out of range or wrong value"
          else
             echo "$updated_rows"
             
          fi
          echo "rows updated successfully"
          break 
         
      else 
         echo "Wrong Choice" 
         break
      fi 
      
    done 

} 
