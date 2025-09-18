#! /usr/bin/bash

Dir_Name="$(dirname "$0")"

Dir_Path="$(cd "$Dir_Name" && pwd)" 

current_path="$(dirname "$Dir_Path")" 


function create_table() {
      #read database name from user 
    read -p "Enter table name: " table_name 


    #replace any space with _ 
    table_name=$(tr ' ' '_' <<<"$table_name")


    #check if user enter a name start with number or special character 
    if [[ $table_name =~ ^[A-Za-z] ]] ; then 
        table_path="./DBMS/$1/$table_name"
        if [ -f "$table_path" ]; then
            echo "Table Name already exist"
        else
           #create table and metadata table as a hidden file
            touch "$current_path/DBMS/$1/${table_name}_metadata"
            touch "$current_path/DBMS/$1/${table_name}"
            echo "Table $table_name created successfully" 
           #read number of columns and their names and datatype from user 
           read -p "Enter number of columns you want to create: " col_num
           for ((i=1; i<=col_num;)); do
                read -p "Enter column name $i : " col_name
                read -p "Enter column $col_name data type : " col_type
                col_name=$(tr ' ' '_' <<<"$col_name")
                if [[ $col_name =~ ^[A-Za-z] ]] ; then 
                   #write column names and datatypes in metadatafile 
                   echo "$col_name $col_type" >> "$current_path/DBMS/$1/${table_name}_metadata"
                   ((i++)) 
                else 
                   echo "invalid column name"
                 
                fi
           done
           echo "All columns created successfully"
        fi
     
    else
       echo "invalid table name"
    fi 
} 
