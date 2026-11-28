# SKYLINE OS TERMINAL INTERFACE
[[ $- != *i* ]] && return

tput civis
echo -e "\e[1;37m"

lines=(
    "/###########@  #@   /#  #@    /#  #@         #@  #@       #@  /###########@"
    "#@             #@  /#   #@   /#   #@         #@  #@\      #@  #@           "
    "\###########\  #####@    \####/   #@         #@  #@ \     #@  ###########@ "
    "           @#  #@  \#      #@     #@         #@  #@  \    #@  #@           "
    "           @#  #@   \#     #@     #@         #@  #@   \   #@  #@           "
    "###########/   #@    \#    #@     ########@  #@  #@    \  #@  \###########@"
)

len=${#lines[0]}
for ((col=1; col<=len; col++)); do
    for row in {0..5}; do
        if [ $col -eq $len ]; then
            printf "%s\n" "${lines[$row]}"
        else
            printf "%s  \n" "${lines[$row]:0:$col}"
        fi
    done
    [ $col -lt $len ] && tput cuu 6
    sleep 0.015
done

for ((blink=1; blink<=3; blink++)); do
    sleep 0.15
    tput cuu 6
    for row in {0..5}; do
        printf "\e[2K\n"
    done
    sleep 0.15
    tput cuu 6
    for row in {0..5}; do
        printf "%s\n" "${lines[$row]}"
    done
done

echo ""
type_line() {
    local text="$1"
    for ((i=0; i<${#text}; i++)); do
        printf "%s█" "${text:$i:1}"
        sleep 0.045
        printf "\b \b"
    done
    printf "\n"
}

type_line "your name: Andrew Novak"
sleep 0.2
type_line "your nickname: ver1fy"
sleep 0.3
type_line "Welcome to SKYLINE!"

tput cnorm
echo -e "\e[0m"


# SKYLINE VISUAL COMMANDS
scan() {
    tput civis
    echo -e "\e[1;37m[ SKYLINE // DEEP NETWORK RECONNAISSANCE v4.2 ]\e[0m"
    echo "====================================================================="
    local nodes=(
        "bOS_CORE_MAINFRAME_01   | PORT 443  | RSA-4096"
        "CITY_CAMERA_GRID_NORTH  | PORT 8080 | RTSP_STREAM"
        "TRAFFIC_CONTROL_MATRIX  | PORT 22   | SSH_TUNNEL"
        "NEURAL_RELAY_SATELLITE  | PORT 9001 | ENCRYPTED_BUS"
        "FINANCIAL_VAULT_GATEWAY | PORT 8443 | TLS_1.3_STRICT"
    )
    for node in "${nodes[@]}"; do
        local ip="172.$((16+RANDOM%15)).$((RANDOM%255)).$((1+RANDOM%254))"
        printf "  > PROBING %-15s -> %-45s " "$ip" "$node"
        sleep 0.35
        if (( RANDOM % 3 == 0 )); then
            echo -e "\e[1;31m[ HARDENED ]\e[0m"
        else
            echo -e "\e[1;37m[ VULNERABLE ]\e[0m"
        fi
    done
    echo "====================================================================="
    echo -e "\e[1;37m> RECON COMPLETE: 5 SUBNET NODES MAPPED. READY FOR DECRYPTION.\e[0m\n"
    tput cnorm
}

decrypt() {
    local lines=(
        "BLOCK 0x01 // TARGET_ID: bOS_CENTRAL_KERNEL_ROOT_ACCESS"
        "BLOCK 0x02 // PAYLOAD: BYPASSING HARDWARE SECURITY MODULE..."
        "BLOCK 0x03 // SESSION_TOKEN: 9F8A-77C1-004E-SKYLINE-OVERRIDE"
        "BLOCK 0x04 // OPERATOR_ALIAS: ver1fy [CLEARANCE LEVEL: OMEGA]"
        "BLOCK 0x05 // STATUS: ALL FIREWALLS DISABLED. GHOST LINK ACTIVE."
    )
    local pool="#@/\\01$%&*?X9Z"
    local plen=${#pool}
    tput civis
    echo -e "\e[1;37m[ SKYLINE // MULTI-LAYER CRYPTOGRAPHIC DECRYPTOR ]\e[0m"
    echo "---------------------------------------------------------------------"
    for target in "${lines[@]}"; do
        local len=${#target}
        for ((step=0; step<=len; step++)); do
            local out="\e[1;37m${target:0:$step}\e[2;37m"
            for ((r=step; r<len; r++)); do
                if [ "${target:$r:1}" = " " ]; then
                    out+=" "
                else
                    out+="${pool:$((RANDOM%plen)):1}"
                fi
            done
            printf "\r  %b\e[0m" "$out"
            sleep 0.025
        done
        printf "\n"
        sleep 0.15
    done
    echo "---------------------------------------------------------------------"
    tput cnorm
}

wipe() {
    tput civis
    echo ""
    for i in 3 2 1; do
        printf "\r\e[1;37m  [ ! ] PURGING LOCAL TRACE LOGS IN %s... \e[0m" "$i"
        sleep 0.25
    done
    printf "\r\e[1;31m  [ OK ] ALL TRACES ERASED FROM MEMORY.   \e[0m\n"
    sleep 0.4
    tput cnorm
    clear && source /etc/profile.d/skyline.sh
}

# Автозапуск при открытии консоли
echo ""
scan
sleep 0.3
decrypt
