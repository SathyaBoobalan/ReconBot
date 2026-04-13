# ReconBot: Automated External Attack Surface Mapper

**Author:** Sathya Boobalan  
**Role:** System Administrator & Penetration Tester

## Overview
ReconBot is a lightweight, automated Bash script designed to streamline the reconnaissance phase of a penetration test or bug bounty engagement. It chains together industry-standard tools to map out a target's external attack surface with minimal manual intervention.

As a System Administrator, I built this to automate repetitive infrastructure discovery tasks, allowing me to focus my time on manual vulnerability exploitation rather than data gathering.

## Features
1. **Subdomain Enumeration:** Utilizes `subfinder` to rapidly discover passive subdomains.
2. **Alive Host Detection:** Pipes results into `httpx` to filter out dead DNS records and identify active web servers.
3. **Automated Port Scanning:** Extracts live targets and feeds them into `nmap` for a fast top-1000 port scan.
4. **Structured Output:** Automatically generates a dated directory and saves all output logically for easy integration into reporting tools.

## Prerequisites
This script requires the following tools to be installed and added to your system's `$PATH`:
* [Subfinder](https://github.com/projectdiscovery/subfinder) (ProjectDiscovery)
* [HTTPX](https://github.com/projectdiscovery/httpx) (ProjectDiscovery)
* Nmap

## Installation
Clone the repository and make the script executable:

\`\`\`bash
git clone https://github.com/your_github_username/ReconBot.git
cd ReconBot
chmod +x reconbot.sh
\`\`\`

## Usage
Provide the target domain as the only argument:

\`\`\`bash
./reconbot.sh target.com
\`\`\`

**Example Output:**
\`\`\`text
[*] Checking dependencies...
[+] Creating directory structure for target.com...
[*] Phase 1: Enumerating subdomains with Subfinder...
[+] Found 142 subdomains.
[*] Phase 2: Probing for live hosts with HTTPX...
[+] Found 28 alive hosts responding to HTTP/HTTPS.
[*] Phase 3: Initiating Nmap scan on alive hosts...
[+] Nmap scan complete. Results saved to nmap_results.txt
[✔] Reconnaissance completed successfully for target.com!
\`\`\`

## Disclaimer
This tool is designed for educational purposes and authorized penetration testing only. Ensure you have explicit permission from the target before initiating any scans.
