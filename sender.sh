#!/bin/bash

if [ $# -eq 3 ]; then
        if [[ ! "$1" =~ ^[a-zA-Z0-9\ .-_]+$ ]]; then
                echo "Numele hostului poate contine doar litere, cifre, spatii, ., -, _"
        elif [[ ! "$3" =~ ^[a-zA-Z0-9\ .-_]+$ ]]; then
                echo "Numele fisierului poate contine doar litere, cifre, spatii, ., -, _"
        elif [[ ! "$2" =~ ^[0-9]+$ ]]; then
                echo "Portul trebuie sa fie un numar mai mare de 1024 si mai mic sau egal cu 65535"
        elif [ $2 -gt 65535 ] || [ $2 -lt 1025 ] ; then
                echo "Portul trebuie sa fie un numar mai mare de 1024 si mai mic sau egal cu 65535"
        else
                if [ ! -f "$3" ]; then
                        echo "Nu am gasit fisierul $3"
                fi
                nc $1 $2 < "$3"
        fi
else
        echo "Numar incorect de argumente"
        echo "Argumente acceptate: <host> <port> <nume_fisier>"
fi