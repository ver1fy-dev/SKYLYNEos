#!/bin/bash
sleep 1

printf '\e]11;#000000\a'
printf '\e]10;#FFFFFF\a'
clear
tput civis

echo -e "\e[1;37m"
mapfile -t bos_lines << "ART"
#@             /########\   /###########@
#@            #@        @#  #@
#@####\       #@        @#  \##########\
#@    @#      #@        @#             @#
#@    @#      #@        @#             @#
#@####/        \########/   ###########/
ART

len=${#bos_lines}

# 1. Живая печать bOS с утолщенным курсором
for ((col=1; col<=len; col++)); do
    for row in {0..5}; do
        if [ $col -lt $len ]; then
            printf "  %s██\n" "${bos_lines[$row]:0:$col}"
        else
            printf "  %s  \n" "${bos_lines[$row]:0:$col}"
        fi
    done
    [ $col -lt $len ] && tput cuu 6
    sleep 0.02
done

# 2. Тройное моргание логотипа bOS
for ((blink=1; blink<=3; blink++)); do
    sleep 0.15
    tput cuu 6
    for row in {0..5}; do
        printf "\e[2K\n"
    done
    sleep 0.15
    tput cuu 6
    for row in {0..5}; do
        printf "  %s\n" "${bos_lines[$row]}"
    done
done

echo ""
type_dos() {
    local text="$1"
    local speed="${2:-0.015}"
    for ((i=0; i<${#text}; i++)); do
        printf "%s█" "${text:$i:1}"
        sleep "$speed"
        printf "\b \b"
    done
    printf "\n"
}

type_dos "  bOS v4.09 // CORE DIAGNOSTICS & NEURAL BOOT" 0.015
echo "  ============================================================"

# 3. Посимвольный подбор ACCESS KEY формата XXXX-XXXX-XXXX-XXXX
pool="&@#%0123456789"
plen=${#pool}

# Генерируем целевой ключ заранее
TARGET_KEY=""
for seg in 1 2 3 4; do
    for ch in 1 2 3 4; do
        TARGET_KEY+="${pool:$((RANDOM%plen)):1}"
    done
    [ $seg -lt 4 ] && TARGET_KEY+="-"
done

klen=${#TARGET_KEY}
for ((pos=0; pos<=klen; pos++)); do
    # Пропускаем дефисы без лишней задержки
    if [ $pos -lt $klen ] && [ "${TARGET_KEY:$pos:1}" = "-" ]; then
        continue
    fi
    # Делаем 3 быстрых прокрутки для каждого нового символа
    local_spins=3
    [ $pos -eq $klen ] && local_spins=1
    for ((spin=1; spin<=local_spins; spin++)); do
        locked="\e[1;37m${TARGET_KEY:0:$pos}\e[0m"
        rolling="\e[2;37m"
        for ((r=pos; r<klen; r++)); do
            if [ "${TARGET_KEY:$r:1}" = "-" ]; then
                rolling+="-"
            else
                rolling+="${pool:$((RANDOM%plen)):1}"
            fi
        done
        rolling+="\e[0m\e[1;37m"
        if [ $pos -lt $klen ]; then
            printf "\r  ACCESS KEY: [ %b%b ] // CRACKING SYMBOL %02d/16..." "$locked" "$rolling" "$((pos - pos/5 + 1))"
            sleep 0.035
        else
            printf "\r  ACCESS KEY: [ %b ] // [ BYPASSED ]          \n" "$locked"
        fi
    done
done
echo "  ============================================================"
sleep 0.2

# 4. Ровно 20 системных проверок TRUE / FALSE
check_mod() {
    local name="$1"
    local status="$2"
    printf "  %-48s " "$name"
    sleep 0.22
    if [ "$status" = "TRUE" ]; then
        printf "[ \e[1;37mTRUE\e[0m\e[1;37m ]\n"
    else
        printf "[ \e[1;31mFALSE\e[0m\e[1;37m ]\n"
        sleep 0.35
        printf "    -> INJECTING EXPLOIT PAYLOAD 0x8F4A...        [ \e[1;37mTRUE\e[0m\e[1;37m ]\n"
    fi
    sleep 0.12
}

check_mod "01. INIT KERNEL_HOOK_DRIVER.SYS" "TRUE"
check_mod "02. MOUNT ENCRYPTED_FS (/dev/nvme0n1p2)" "TRUE"
check_mod "03. VERIFY BIO_SIGNATURE [unknown]" "FALSE"
check_mod "04. CONNECT SATELLITE_UPLINK_NODE_07" "FALSE"
check_mod "05. BYPASS FIREWALL_DAEMON (PORT 443)" "TRUE"
check_mod "06. INJECT SKYLINE_WORM_v4.2" "FALSE"
check_mod "07. LOAD VIRTUAL_MEMORY_MAP [64GB]" "TRUE"
check_mod "08. OVERRIDE WATCHDOG_TIMER_IRQ" "TRUE"
check_mod "09. SCAN SUBNET_GATEWAY_192.168.0.1" "TRUE"
check_mod "10. DISABLE TELEMETRY_BEACON_SERVICE" "FALSE"
check_mod "11. ALLOCATE SHADOW_BUFFER_SPACE" "TRUE"
check_mod "12. HANDSHAKE DARKNET_RELAY_04" "TRUE"
check_mod "13. SPOOF MAC_ADDRESS [00:1A:2B:3C:4D:5E]" "TRUE"
check_mod "14. UNLOCK RESTRICTED_KERNEL_RING_0" "FALSE"
check_mod "15. MOUNT GHOST_OVERLAY_FILESYSTEM" "TRUE"
check_mod "16. INJECT PACKET_SNIFFER_MODULE" "TRUE"
check_mod "17. CLEAR AUDIT_TRAIL_LOGS (/var/log)" "TRUE"
check_mod "18. ESTABLISH REVERSE_SSH_TUNNEL" "TRUE"
check_mod "19. SYNC NEURAL_INTERFACE_BUS" "TRUE"
check_mod "20. SPOOF TRACE_LOGS [GHOST_MODE]" "TRUE"

echo "  ============================================================"
echo ""
# 5. Вывод NAME: unknown и NICKNAME: unknown
type_dos "  > NAME: unknown" 0.025
type_dos "  > NICKNAME: unknown" 0.025
echo ""

# 6. Загрузка на ~5 секунд с реалистичными зависаниями
total=40
for ((b=1; b<=total; b++)); do
    pct=$(( b * 100 / total ))
    bar=""
    for ((j=1; j<=total; j++)); do
        if [ $j -le $b ]; then bar+="#"; else bar+="."; fi
    done
    printf "\r  OVERRIDING SHELL: [%s] %3d%%" "$bar" "$pct"

    if [ $b -eq 9 ]; then
        sleep 1.1
    elif [ $b -eq 23 ]; then
        sleep 1.4
    elif [ $b -eq 35 ]; then
        sleep 0.9
    elif [ $b -gt 35 ]; then
        sleep 0.02
    else
        sleep 0.04
    fi
done
printf "\n\n"

# 7. Красное тревожное предупреждение после 100% загрузки
echo -e "\e[1;31m"
for ((w=1; w<=3; w++)); do
    printf "\r  [ ! ] ALERT: INTRUSION DETECTED BY bOS SECURITY DAEMON [ ! ]"
    sleep 0.25
    printf "\r  \e[2K"
    sleep 0.15
done
printf "  [ ! ] ALERT: INTRUSION DETECTED BY bOS SECURITY DAEMON [ ! ]\n"
echo -e "\e[1;37m"
type_dos "  > COUNTER-TRACE DETECTED... EXECUTING SKYLINE VIRAL PAYLOAD." 0.02
type_dos "  > bOS TRACKER CORRUPTED. ROOT ACCESS SECURED." 0.025

sleep 1.2
tput cnorm
echo -e "\e[0m"
