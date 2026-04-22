#!/bin/bash

if [ $# -lt 1 ]; then
        echo "Nu sunt argumente"
        echo "Argumente acceptate:"
        echo "0 <nume> - creeaza un nou client cu numele introdus si cu soldul 0"
        echo "1 <nume> <numar> - modifica soldul curent al clientului cu +- numarul introdus"
        echo "2 <nume> - sterge clientul cu numele introdus daca exista"
        echo "3 - afiseaza lista cu toti clientii si soldul acestora"
fi

case $1 in
        0)
                if [ $# -ne 2 ]; then
                        echo "Numar gresit de argumente, comanda corecta: 0 <nume>"
                elif [[ ! "$2" =~ ^[a-zA-Z\ ]+$ ]]; then
                        echo "Numele trebuie sa contina doar litere si spatii"
                else
                        if [ -e bank.csv ]; then
                                if [ "$(grep -w "$2" bank.csv)" != "" ]; then
                                        echo "Exista deja un client cu numele $2"
                                fi
                        else
                                touch bank.csv
                        fi
                        echo "$2 0" >> bank.csv
                        echo "Am creat clientul $2 cu balanta 0"
                fi
                ;;
        1)
                if [ $# -ne 3 ]; then
                        echo "Numar gresit de argumente, comanda corecta: 1 <nume> <numar>"
                elif [[ ! ("$2" =~ ^[a-zA-Z\ ]+$ && "$3" =~ ^-?[0-9]+$) ]]; then
                        echo "Numele trebuie sa contina doar litere sau spatii, iar numarul doar cifre"
                elif [ ! -s bank.csv ]; then 
                        echo "Nu exista clienti, creati un client nou cu optiunea 0 <nume>"
                elif [ "$(grep -w "$2" bank.csv)" == "" ]; then
                        echo "Nu avem clientul cu numele $2"
                else
                        while [ -s bank.csv ]; do
                                aux=$(head -n 1 bank.csv)
                                aaux=($aux) 
                                if [ "$2" == "${aaux[*]:0:${#aaux[@]}-1}" ]; then
                                        n=$(( ${aaux[${#aaux[@]} - 1]} + $3 ))
                                        echo "$2 $n" >> bank.csv.temp
                                        echo "Clientul $2 are noua balanta de $n"
                                else
                                        echo "$aux" >> bank.csv.temp
                                fi
                                tail -n +2 bank.csv > bank.temp && mv bank.temp bank.csv
                        done
                        mv bank.csv.temp bank.csv
                fi
                ;;
        2)
                if [ $# -ne 2 ]; then
                        echo "Numar gresit de argumente, comanda corecta: 2 <nume>"
                elif [[ ! "$2" =~ ^[a-zA-Z\ ]+$ ]]; then
                        echo "Numele trebuie sa contina doar litere si spatii"
                elif [ ! -s bank.csv ]; then 
                        echo "Nu exista clienti, creati un client nou cu optiunea 0 <nume>"
                elif [ "$(grep -w "$2" bank.csv)" == "" ]; then
                        echo "Nu avem clientul cu numele $2"
                else
                        while [ -s bank.csv ]; do
                                aux=$(head -n 1 bank.csv)
                                aaux=($aux) 
                                if [ "$2" == "${aaux[*]:0:${#aaux[@]}-1}" ]; then
                                        echo "Am sters clientul $2"
                                else
                                        echo "$aux" >> bank.csv.temp
                                fi
                                tail -n +2 bank.csv > bank.temp && mv bank.temp bank.csv
                        done
                        mv bank.csv.temp bank.csv
                fi
                ;;
        3)
                if [ -s bank.csv ]; then
                        echo "Client Balanta"
                        cat bank.csv
                else
                        echo "Nu exista clienti"
                fi
                ;;
        *):
                echo "Optiune neacceptata. Incercati una din urmatoarele optiuni(0/1/2/3):"
                echo "0 <nume> - creeaza un nou client cu numele introdus si cu soldul 0"
                echo "1 <nume> <numar> - modifica soldul curent al clientului cu +- numarul introdus"
                echo "2 <nume> - sterge clientul cu numele introdus daca exista"
                echo "3 - afiseaza lista cu toti clientii si soldul acestora"
                ;;
esac