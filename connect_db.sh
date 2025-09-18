
#! /usr/bin/bash
Dir_Name="$(dirname "$0")"

Dir_Path="$(cd "$Dir_Name" && pwd)" 

current_path="$(dirname "$Dir_Path")" 


databases=$(ls -F "$current_path/DBMS" | grep '/' | tr '/' ' ')


select choice in $databases "Exit"; do
    if [[ $choice == "Exit" ]]; then
        source "$Dir_Path/menue1.sh"
    elif [[ -n $choice ]]; then
        database_name=$choice 
        select choice in "Create Table" "Drop Table" "Select from Table" "Delete from table"  "Update Table" "Insert in Table" "Exit"
        do 
            case $REPLY in 
                1)
                 select choice in   "Create Table" "Exit"
                   do
                      case $REPLY in 
                       1) 
                          source "$Dir_Path/create_table.sh"
                          create_table "$database_name"
                        ;;
                        2)
                           break
                        ;;
                        esac
                   done
                ;;
                2) 
                  select choice in   "Create Table" "Exit"
                   do
                      case $REPLY in 
                       1) 
                          source "$Dir_Path/drop_table.sh"
                          drop_table "$database_name"
                       ;;
                       2)
                          break 
                       ;;
                       esac
                   done
                ;; 
                3)
                  select choice in "select all"  "select with codition"  "select specific column" "Exit"
                   do 
                       case $REPLY in 
                       1) 
                          source "$Dir_Path/select_from.sh"
                          select_all "$database_name"
                       ;;
                       2)
                          source "$Dir_Path/select_from.sh"
                          select_by_col "$database_name"
                       ;;  
                       3)
                         source "$Dir_Path/select_from.sh"
                          select_spec_col "$database_name"
                       ;;
                       4)
                          break
                       ;; 
                       esac
                   done 
                  
                   
                ;;
                4)
                   select choice in "delete all rows"  "delete specific rows"  "Exit"
                   do 
                       case $REPLY in 
                       1) 
                          source "$Dir_Path/delete_from.sh"
                          delete_all_rows "$database_name"
                       ;;
                       2)
                          source "$Dir_Path/delete_from.sh"
                          delete_specific_rows "$database_name"
                      
                       ;;
                       3)
                          break
                       ;; 
                       esac
                   done 
                   
                ;;
                5)
                   select choice in "update rows"  "Exit"
                   do 
                       case $REPLY in 
                       1) 
                          source "$Dir_Path/update_table.sh"
                          update_rows "$database_name"
                       ;;
                       2)
                         break 
                       ;; 
                       esac
                   done
                ;;
                6) 
                  select choice in "update rows"  "Exit"
                   do 
                      case $REPLY in 
                       1) 
                          source "$Dir_Path/insert.sh"
                          inert_in_table "$database_name"
                       ;;
                       2) 
                         break 
                       ;;
                       esac
                   done
                   
                ;;
                7) 
                   break 
                ;;
            esac 
          
        done 
    else
        echo "Wrong Choice"
    fi
done




