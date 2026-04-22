#!/bin/bash

if [ $# -eq 0 ]; then
        echo "Nu sunt argumente"
        echo "Argumente acceptate:"
        echo "<nume_fisier>"
        echo "<port> <nume_fisier>"
elif [ $# -eq 1 ]; then
        if [[ ! "$1" =~ ^[a-zA-Z0-9\ .-_]+$ ]]; then
                echo "Numele poate contine doar litere, cifre, spatii, ., -, _"
        else
                if [ ! -d recived_files ]; then
                        mkdir recived_files
                fi
                if [ -e recived_files/"$1" ]; then
                        i="2"
                        while [[ ! "$i" =~ ^[01]$ ]]; do
                                read -p "Exista deja un fisier cu numele acesta. Doriti sa il inlocuiti?(0/1): " i
                        done
                        if [ $i == "0" ]; then
                                exit 1
                        fi
                fi
                j=8300
                while [ $(lsof -i:$j) != "" ]; do
                        j=$(( j + 1 ))
                done
                echo "Ascultam pe portul $j:"
                nc -l $j > "recived_files/$1"
        fi
elif [ $# -eq 2 ]; then
        if [[ ! "$2" =~ ^[a-zA-Z0-9\ .-_]+$ ]]; then
                echo "Numele fisierului poate contine doar litere, cifre, spatii, ., -, _"
        elif [[ ! "$1" =~ ^[0-9]+$ ]]; then
                echo "Portul trebuie sa fie un numar mai mare de 1024 si mai mic sau egal cu 65535"
        elif [ $1 -gt 65535 ] || [ $1 -lt 1025 ] ; then
                echo "Portul trebuie sa fie un numar mai mare de 1024 si mai mic sau egal cu 65535"
        elif [ "$(lsof -i:$1)" != "" ]; then
                echo "Portul $1 este deja folosit"
        else
                if [ ! -d recived_files ]; then
                        mkdir recived_files
                fi
                if [ -e recived_files/"$2" ]; then
                        i="2"
                        while [[ ! "$i" =~ ^[01]$ ]]; do
                                read -p "Exista deja un fisier cu numele acesta. Doriti sa il inlocuiti?(0/1): " i
                        done
                        if [ $i == "0" ]; then
                                exit 1
                        fi
                fi
                echo "Ascultam pe portul $1:"
                nc -l $1 > "recived_files/$2"
        fi
else
        echo "Prea multe argumente"
        echo "Argumente acceptate:"
        echo "<nume_fisier>"
        echo "<port> <nume_fisier>"
fi