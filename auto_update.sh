#!/bin/bash       
#shebang tells linux to use the bash interpreter
GREEN='\033[0;32m'
NC='\033[0m'
# check for user as root if $EUID is 0 then root user
if ["$EUID" -ne 0]
	then echo "please run as root"
	exit
fi
echo -e "${GREEN}[+] starting system update....${NC}"
apt update -y
echo -e "${GREEN}[+] Upgrading Packages...${NC}"
apt upgrade -y
echo -e "${GREEN}[+]  cleaning up unnecessary files....${NC}"
apt autoremove -y
apt autoclean -y
echo -e "${GREEN}[+] System update & cleanup complet${NC}"

