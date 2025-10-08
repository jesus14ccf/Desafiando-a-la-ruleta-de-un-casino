#!/bin/bash



# Ctrl + c 

function ctrl_c(){
  tput civis
  echo -e "\n\n[!] Saliendo...\n"

  tput cnorm && exit 1

}

# Ctrl + c 
trap ctrl_c INT 

sleep 10


























