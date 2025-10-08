#!/bin/bash


#Colours
greenColour="\e[0;32m\033[1m"
endColour="\033[0m\e[0m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"


# Ctrl + c 

function ctrl_c(){
  echo -e "\n\n${redColour}[!] Saliendo...${endColour}\n"

  tput cnorm && exit 1
}

# Ctrl + c 
trap ctrl_c INT


#variable global
#trap parameter_counter=0

#Funciones

function helpPanel(){
  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Uso:${endColour} ${purpleColour} $0 ${endColour}\n"
  echo -e "\t${blueColour}-m)${endColour} ${grayColour}Dinero con el que se desea jugar${endColour}"
  echo -e "\t${blueColour}-t)${endColour} ${grayColour}Tecnica que se desea utilizar (${endColour}${yellowColour}martingala${endColour} ${grayColour}/${endColour} ${yellowColour}inverseLabrouchere${endColour}${grayColour})${endColour}\n"

  exit 1
}

function martingala(){
  
  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Dinero actual:${endColour} ${yellowColour}$money€${endColour}\n"
  echo -ne "[+] Cuanto dinero tienes pensado apostar? --> " && read apuesta_inicial
  echo -ne "[+] ¿A que deseas apostar continuamente (par/impar)? --> " && read par_impar

  echo -e "\n[+] Vamos a jugar con una cantidad inicial de $apuesta_inicial€ a $par_impar"
 
  tput civis 
  while true; do
    random_number="$(($RANDOM % 37))"
    echo -e "\n[+] Ha salido el numero $random_number"
      
    if [ "$(($random_number % 2))" -eq 0 ]; then
      
      if [ "$random_number" -eq 0 ]; then 
        echo -e "\n[+] Ha salido el 0 por lo tando perdemos"
      else 
        echo -e "\n[+] El numero que ha salido es par"
      fi

     else
       echo -e "\n[+] El numero que ha salido es impar"
     fi
     sleep 2

  done  
  tput cnorm #recupero el cursor

}



# Almaceno lo que el usuario escriba "m:t:h" en la variable arg
while getopts "m:t:h" arg; do 
  case $arg in 
    m) money=$OPTARG;;
    t) technique=$OPTARG;;
    h) helpPanel;;
  esac
done


if [ $money ] && [ $technique ]; then
  if [ "$technique" == "martingala" ]; then
    echo -e "\nEntrando"
    martingala  
  else
    echo -e "\n${redColour}[!] La tecnica introducida no existe${endColour}"
    helpPanel
  fi
else
  helpPanel
fi























