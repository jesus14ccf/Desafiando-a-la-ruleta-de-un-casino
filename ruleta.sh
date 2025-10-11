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
  echo -ne "${yellowColour}[+]${endColour} ${grayColour}Cuanto dinero tienes pensado apostar?${endColour} ${yellowColour}-->${endColour} " && read apuesta_inicial
  echo -ne "${yellowColour}[+]${endColour} ${grayColour}¿A que deseas apostar continuamente${grayColour} ${blueColour}(par/impar)${endColour}${grayColour}?${endColour} ${yellowColour}-->${endColour} " && read par_impar

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Vamos a jugar con una cantidad inicial de${endColour} ${blueColour}$apuesta_inicial€${endColour} ${grayColour}a${endColour} ${blueColour}$par_impar${endColour}"
  

  backup_apuestaInicial=$apuesta_inicial

  tput civis 

  declare contador_tiradas=0
  declare contador_pares=0
  declare jugadas_malas=" "
  declare contador_0=0 
  declare contador_impares=0

  while true; do
    contador_tiradas=$(($contador_tiradas+1))
    money=$(($money - $apuesta_inicial))
#    echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Acabas de apostar${endColour} ${yellowColour}$apuesta_inicial€${endColour} ${grayColour}y tienes${endColour} ${yellowColour}$money€${endColour}" 

    random_number="$(($RANDOM % 37))"
    
#    echo -e "${yellowColour}[+]${endColour} ${grayColour}Ha salido el numero${endColour} ${greenColour}$random_number${endColour}"
    
     if [ ! "$money" -lt 0 ]; then
        if [ "$par_impar" == "par" ]; then 
            if [ "$(($random_number % 2))" -eq 0 ]; then
              
                if [ "$random_number" -eq 0 ]; then 
#                 echo -e "\n${redColour}[!] Ha salido el 0 por lo tando perdemos${endColour}"
                  contador_0=$(($contador_0+1))

                  apuesta_inicial=$(($apuesta_inicial*2))
                  jugadas_malas+="$random_number "
                else    
#                 echo -e "\n${yellowColour}[+]${endColour} ${greenColour}El numero que ha salido es par, ganas!!${endColour}"
                  contador_pares=$(($contador_pares+1))
                  reward=$(($apuesta_inicial*2))

#                 echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Ganas un total de${endColour} ${yellowColour}$reward€${endColour}"
                  money=$(($money + $reward))
                  jugadas_malas=""

#                  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Tienes${endColour} ${yellowColour}$money€${endColour}"

                  apuesta_inicial=$backup_apuestaInicial
                fi
            else
#              echo -e "\n${redColour}[!] El numero que ha salido es impar, has perdido${endColour}"
               apuesta_inicial=$(($apuesta_inicial*2))

               jugadas_malas+="$random_number "
            fi
        fi

       if [ "$par_impar" == "impar" ]; then 
          if [ "$(($random_number % 2))" -eq 1 ]; then
            
              if [ "$random_number" -eq 0 ]; then 
#                echo -e "\n${redColour}[!] Ha salido el 0"
                contador_0=$(($contador_0+1))

                apuesta_inicial=$(($apuesta_inicial*2))
                jugadas_malas+="$random_number "
              else    
#                echo -e "\n${yellowColour}[+]${endColour} ${greenColour}El numero que ha salido es impar, ganas!!${endColour}"
                contador_impares=$(($contador_impares+1))
                reward=$(($apuesta_inicial*2))

#                echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Ganas un total de${endColour} ${yellowColour}$reward€${endColour}"
                money=$(($money + $reward))
                jugadas_malas=""
#                echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Tienes${endColour} ${yellowColour}$money€${endColour}"

                apuesta_inicial=$backup_apuestaInicial
              fi
          else
#             echo -e "\n${redColour}[!] El numero que ha salido es par, has perdido${endColour}"
             apuesta_inicial=$(($apuesta_inicial*2))
             contador_pares=$(($contador_pares+1))

             jugadas_malas+="$random_number "
          fi
      fi

    else
      echo -e "\n${redColour}[!] Te has quedado sin dinero${endColour}"
      echo -e "\n${redColour}[!] Han sido un total de $(($contador_tiradas-1)) tiradas${endColour}"
      echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Han sido un total de${endColour} ${yellowColour}$contador_pares${endColour} ${grayColour}numeros pares${endColour}"
      echo -e "\n${redColour}[!] Han sido un total de [ $jugadas_malas ] jugadas malas consecutivas${endColour}"
     
      tput cnorm; exit 0
     fi
  done
  tput cnorm #recupero el cursor

}



function inverseLabrouchere(){
  
  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Dinero actual:${endColour} ${yellowColour}$money€${endColour}\n"
  echo -ne "${yellowColour}[+]${endColour} ${grayColour}¿A que deseas apostar continuamente${grayColour} ${blueColour}(par/impar)${endColour}${grayColour}?${endColour} ${yellowColour}-->${endColour} " && read par_impar
  
  declare -a my_sequence=(1 2 3 4)

  echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Comenzamos con la secuencia${endColour} ${greenColour}[${my_sequence[@]}]${endColour}"
  
  apuesta=$((${my_sequence[0]} + ${my_sequence[-1]}))



  echo -e "${yellowColour}[+]${endColour} ${grayColour}Invertimos${endColour} ${yellowColour}$apuesta€${endColour}"
  echo -e "${yellowColour}[+]${endColour} ${grayColour}Tenemos${endColour} ${yellowColour}$money€${endColour}"


  tput civis
  while true; do
    random_number=$(($RANDOM % 37))
    money=$(($money - $apuesta))
    if [ ! "$money" -lt 0 ]; then
      
      echo -e "${yellowColour}[+]${endColour} ${grayColour}Invertimos${endColour} ${yellowColour}$apuesta€${endColour}"
      echo -e "${yellowColour}[+]${endColour} ${grayColour}Tenemos${endColour} ${yellowColour}$money€${endColour}"

      echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Ha salido el numero${endColour} ${blueColour}$random_number${endColour}"
     
      if [ "$par_impar" == "par" ]; then
              if [ "$(($random_number % 2))" -eq 0 ] && [ "$random_number" -ne 0 ]; then

                echo -e "${yellowColour}[+]${endColour} ${grayColour}El numero es par, ganas${endColour}"
                reward=$(($apuesta * 2))
                let money+=$reward

                echo -e "${yellowColour}[+]${endColour} ${grayColour}Tienes${endColour} ${yellowColour}$money€${endColour}"
                
                my_sequence+=($apuesta)
                my_sequence=(${my_sequence[@]})

                echo -e "${yellowColour}[+]${endColour} ${grayColour}Nuestra nueva secuencia es${endColour} ${greenColour}[${my_sequence[@]}]${endColour}"
            
                    if [ "${#my_sequence[@]}" -ne 1 ]; then
                      apuesta=$((${my_sequence[0]} + ${my_sequence[-1]}))
                    elif [ "${#my_sequence[@]}" -eq 1 ]; then
                      apuesta=${my_sequence[0]}
                    fi

              elif [ "$(($random_number % 2))" -eq 1 ] || [ "$random_number" -eq 0 ]; then
                if [ "$(($random_number % 2))" -eq 1 ]; then
                  echo -e "${redColour}[!] El numero es impar, pierdes!!${endColour}"
                else 
                  echo -e "${redColour}[!] El numero es 0, pierdes${endColour}"
                fi
                
                unset my_sequence[0]
                unset my_sequence[-1] 2>/dev/null
                
                my_sequence=(${my_sequence[@]})

                echo -e "${yellowColour}[+]${endColour} ${grayColour}La secuencia se quedaria de la siguiente forma:${endColour} ${greenColour}[${my_sequence[@]}]${endColour}"
        
                    if [ "${#my_sequence[@]}" -ne 1 ] && [ "${#my_sequence[@]}" -ne 0 ]; then
                      apuesta=$((${my_sequence[0]} + ${my_sequence[-1]}))
                    elif [ "${#my_sequence[@]}" -eq 1 ]; then
                      apuesta=${my_sequence[0]}
                    else
                      echo -e "${redColour}[!] Hemos perdido nuestra secuencia${endColour}"
                      my_sequence=(1 2 3 4)
                      echo -e "${yellowColour}[+]${endColour} ${grayColour}Restablecemos la secuencia a${endColour} ${greenColour}[${my_sequence[@]}]${endColour}"
                      apuesta=$((${my_sequence[0]} + ${my_sequence[-1]}))
                    fi
              fi
      fi

    else
      echo -e "${redColour}[!] Te has quedado sin dinero!!${endColour}"
      tput cnorm; exit 1
    fi
 #   sleep 2

  done

  tput cnorm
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
  elif [ "$technique" == "inverseLabrouchere" ]; then
    inverseLabrouchere
  else 
    echo -e "\n${redColour}[!] La tecnica introducida no existe${endColour}"
    helpPanel
  fi
else
  helpPanel
fi























