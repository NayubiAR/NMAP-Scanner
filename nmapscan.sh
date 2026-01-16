#!/bin/bash

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' 

echo -e "${BLUE}=======================================${NC}"
echo -e "${GREEN}    NMAP INTERACTIVE SCANNER BY BEE    ${NC}"
echo -e "${BLUE}=======================================${NC}"

read -p "Masukkan IP Target: " target

echo -e "\nPilih Jenis Scan:"
echo "1) Fast Scan (Top 1000 ports)"
echo "2) Full Port Scan (Semua 65535 port - 5000 packet dengan Informasi Default)"
echo "3) Full Port Scan (Semua 65535 port - 2000 packet dengan Informasi Default)"
echo "4) Full Port Scan (Semua 65535 port - 5000 packet, Sangat Agresif dengan Informasi Default, Service Version, OS dan Default Script)"
echo "5) Full Port Scan (Semua 65535 port - 2000 packet, Kurang Agresif dengan Informasi Default, Service Version, OS dan Default Script)"
echo "6) Detail Scan (Service Version, OS, Default Script dengan Port pilihan)"
echo "7) Custom Port Scan (Input port manual)"
echo "8) Vulnerability Scan (Cek CVE/Celah Keamanan -Catatan: Bash ini sangat berisik dan intensif)"
echo "9) Ghost Scan (Extreme Stealth lewat DNS - Sangat Lambat)"
echo "10) Exit"
read -p "Masukkan pilihan (1-10): " choice

case $choice in
    1)
        echo -e "${GREEN}[+] Menjalankan Fast Scan...${NC}"
        sudo nmap -F --stats-every 1m --reason $target -oN pilihan_ke_1_$target.txt
        ;;
    2)
        echo -e "${GREEN}[+] Menjalankan Full Port Scan Pilihan ke 2 (Semua Port)...${NC}"
        sudo nmap -p- --min-rate 5000 $target -Pn --stats-every 1m --reason -oN pilihan_ke_2_$target.txt
        ;;
    3)
        echo -e "${GREEN}[+] Menjalankan Full Port Scan Pilihan ke 3 (Semua Port)...${NC}"
        sudo nmap -p- --min-rate 2000 $target -Pn --stats-every 1m --reason -oN pilihan_ke_3_$target.txt
        ;;
        
    4)
        echo -e "${GREEN}[+] Menjalankan Full Port Scan Pilihan ke 4 (Semua Port)...${NC}"
        sudo nmap -p- --min-rate 5000 $target -sV -sC -A -Pn -v --stats-every 1m --reason -oN pilihan_ke_4_$target.txt
        ;;
    5)
        echo -e "${GREEN}[+] Menjalankan Full Port Scan Pilihan ke 5 (Semua Port)...${NC}"
        sudo nmap -p- --min-rate 2000 $target -sV -sC -Pn -v --stats-every 1m --reason -oN pilihan_ke_5_$target.txt
        ;;
    6)
        read -p "Masukkan port yang ingin di-scan (contoh: 22,80,443): " ports
        echo -e "${GREEN}[+] Menjalankan Detail Scan pada port $ports...${NC}"
        sudo nmap -p$ports -sV -sC -A --stats-every 1m --reason $target -oN pilihan_ke_6_$target.txt
        ;;
    7)
        read -p "Masukkan port manual: " ports
        echo -e "${GREEN}[+] Menjalankan scan pada port $ports...${NC}"
        sudo nmap -p$ports --stats-every 1m --reason $target -oN pilihan_ke_7_$target.txt
        ;;
    8)
        echo -e "${GREEN}[+] Menjalankan Vulnerability Scan...${NC}"
        sudo nmap --script vuln --stats-every 1m --reason $target -oN pilihan_ke_8_$target.txt
        ;;
    9)
        echo -e "${GREEN}[+] Ghost Scan...${NC}"
        sudo nmap -sS -T2 -f --data-length 32 --source-port 53 --spoof-mac 0 --stats-every 1m --reason $target -oN pilihan_ke_9_$target.txt
        ;;
    10)
        echo "Keluar..."
        exit 0
        ;;
    *)
        echo "Pilihan tidak valid."
        ;;
esac
