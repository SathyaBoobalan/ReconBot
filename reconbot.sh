#!/bin/bash

# ==============================================================================
# ReconBot: Automated External Attack Surface Mapper
# Author: Sathya Boobalan
# Description: Automates subdomain enumeration, live host detection, and port scanning.
# ==============================================================================

# Define Colors for Terminal Output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Banner
echo -e "${BLUE}"
echo "==============================================================="
echo "   ____                      ____        __    "
echo "  / __ \___  _________  ____/ __ )____  / /_   "
echo " / /_/ / _ \/ ___/ __ \/ __ \ __  / __ \/ __/   "
echo "/ _, _/  __/ /__/ /_/ / / / / /_/ / /_/ / /_    "
echo "/_/ |_|\___/\___/\____/_/ /_/_____/\____/\__/    "
echo "                                                "
echo " Automated External Attack Surface Mapping      "
echo "==============================================================="
echo -e "${NC}"

# Check for target argument
if [ -z "$1" ]; then
    echo -e "${RED}[!] Usage: ./reconbot.sh <target.com>${NC}"
    exit 1
fi

TARGET=$1
DATE=$(date +"%Y-%m-%d")
DIR="${TARGET}_recon_${DATE}"

# Check Dependencies
echo -e "${YELLOW}[*] Checking dependencies...${NC}"
for tool in subfinder httpx nmap; do
    if ! command -v $tool &> /dev/null; then
        echo -e "${RED}[!] $tool is not installed. Please install it first.${NC}"
        exit 1
    fi
done

# Create Directory Structure
echo -e "${GREEN}[+] Creating directory structure for $TARGET...${NC}"
mkdir -p $DIR
cd $DIR

# Step 1: Subdomain Enumeration
echo -e "${YELLOW}[*] Phase 1: Enumerating subdomains with Subfinder...${NC}"
subfinder -d $TARGET -all -silent > subdomains.txt
COUNT=$(wc -l < subdomains.txt)
echo -e "${GREEN}[+] Found $COUNT subdomains.${NC}"

# Step 2: Live Host Detection
echo -e "${YELLOW}[*] Phase 2: Probing for live hosts with HTTPX...${NC}"
cat subdomains.txt | httpx -silent -threads 50 > alive_hosts.txt
ALIVE_COUNT=$(wc -l < alive_hosts.txt)
echo -e "${GREEN}[+] Found $ALIVE_COUNT alive hosts responding to HTTP/HTTPS.${NC}"

# Step 3: Fast Port Scanning
echo -e "${YELLOW}[*] Phase 3: Initiating Nmap scan on alive hosts...${NC}"
# Extracting just the domains/IPs from httpx output for Nmap
awk -F/ '{print $3}' alive_hosts.txt | sort -u > targets_for_nmap.txt

# Running a top 1000 port scan, saving output to nmap_results.txt
nmap -iL targets_for_nmap.txt -T4 --top-ports 1000 -open -oN nmap_results.txt > /dev/null
echo -e "${GREEN}[+] Nmap scan complete. Results saved to nmap_results.txt${NC}"

# Cleanup and Finish
echo -e "${BLUE}===============================================================${NC}"
echo -e "${GREEN}[✔] Reconnaissance completed successfully for $TARGET!${NC}"
echo -e "${GREEN}[✔] All results are saved in the $DIR directory.${NC}"
echo -e "${BLUE}===============================================================${NC}"