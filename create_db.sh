#! /usr/bin/bash


Dir_Name="$(dirname "$0")"

Dir_Path="$(cd "$Dir_Name" && pwd)" 

current_path="$(dirname "$Dir_Path")"

#create database engine in the current path 
   #mkdir "$current_path/DBMS"
   
   
   #read database name from user 
    read -p "Enter database name: " name 


    #replace any space with _ 
    name=$(tr ' ' '_' <<<"$name")


    #check if user enter a name start with number or special character 
    if [[ $name =~ ^[A-Za-z] ]] ; then 
       mkdir "$current_path/DBMS/$name"
       echo "database created successfully"
    else
       echo "invalid name"
    fi 
    