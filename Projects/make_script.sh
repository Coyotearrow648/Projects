#!/bin/bash

read -p "Enter the name of the script you want to make: " sname
while true; do
    read -p "Do you want to continue with the name ${sname}? (y/n) " answer
    case ${answer,,} in
        y|yes )
            echo "Continuing... "
            nano $sname && chmod 700 $sname
            break
            ;;
        n|no )
            echo "Exiting... "
            exit 0
            ;;
        * )
            echo "Please answer yes or no (y/n) "
            ;;
    esac
done
