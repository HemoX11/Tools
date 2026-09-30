#!/bin/bash

#THIS SCRIPT IS MADE FOR PERSONAL USE AND FOR ARCH-BASED DISTROS
GREEN='\e[32m'
YELLOW='\e[33m'
RESET='\e[0m'

#basic-tools
echo -e "${GREEN}[+] Starting setup....${RESET}" 
sudo pacman -Syu 
sudo pacman -S --needed git which curl gdb python python-pip gcc nasm ropper docker docker-compose nvim fastfetch base-devel cmake ninja uv unicorn 

#for-pwn-plugin-in-gdb
if [ -d "$HOME/pwndbg" ];
then
	echo -e "${YELLOW}[!] PWNDBG Repo already there , skipping...${RESET}"
else
	
	git clone https://github.com/pwndbg/pwndbg 
	cd pwndbg 
	./setup.sh
fi 
#for-pwn-tools
cd ~ 
if [ -d "$HOME/.venv" ];
then
	echo -e "${YELLOW}[!] Venv already there , Skipping...${RESET}"
else	
	python3 -m venv .venv 
	source .venv/bin/activate 
	pip install pwntools 
fi 
#paru 
if [ -d "$HOME/paru" ]; 
then
	echo -e "${YELLOW}[!] Paru already there , Skipping...${RESET}"
else 
	git clone https://aur.archlinux.org/paru.git 
	cd paru/
	makepkg -si
fi 
echo -e  "${GREEN}[+] Setup comeplete ^_^.${RESET}"





