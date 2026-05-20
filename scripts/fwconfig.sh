#!/bin/bash

# --------------------------------------------------
# Linux Firewall Automation Script 
# Description:
# Configure UFW firewall rules to secure
# Linux server traffic and monitor logs.
# --------------------------------------------------

echo "Setting up an enviornment for firewall monitoring which allows and deny traffic to restrict the attack"
sleep 1

# Reset firewall to default configuration
sudo ufw --force reset

# Enable firewall
sudo ufw --force enable 

# Configure default policies
# Deny all incoming traffic
# Allow outgoing traffic 

sudo ufw default deny incoming 
sudo ufw default allow outgoing 

# Enable firewall logging and setting it as medium 
# Firewall events are logged in as log entries 

sudo ufw logging medium

echo "Allowing essential services..."

# TCP is used because services like SSH require reliable, 
# connection-oriented communication with packet delivery verification
# UDP is faster but connectionless and does not guarantee packet delivery

# Allow SSH (remote access)
sudo ufw allow 22/tcp

# Allow HTTP (unencrypted traffic)
sudo ufw allow 80/tcp

# Allow HTTPS secure traffic
sudo ufw allow 443/tcp

# Allow SMTP (mail transfer)
sudo ufw allow 25/tcp 

# Allow DNS
sudo ufw allow 53

echo "Blocking vulnerable ports... "

# Block RDP port used for remote desktop connectivity
sudo ufw deny 3389

# Block SMB port commonly targeted for malware propagation and Windows file sharing attacks
sudo ufw deny 445

# Block insecure Telnet service
sudo ufw deny 23 

# Block NetBIOS port which may expose system information
sudo ufw deny 137 

# Block RPC service due to known security vulnerabilities
sudo ufw deny 135 

echo "Testing blocked ports using Netcat..."

# Simulate connection attempts to blocked ports
# using Netcat to check wheter the firewall blocks them
# and creates log entries

# Attempts connection to blocked RDP port
nc -zv localhost 3389

# Attempts connection to blocked RPC port 
nc -zv localhost 135

echo -e "\n Last five firewall log entries:\n"

# Display the latest 5 firewall-related log entries
# from the Linux kernel log file 

grep UFW /var/log/kern.log | tail -n 5

echo -e "\nFirewall Status:\n"

# Display firewall rules and logging status
sudo ufw status verbose

echo -e "\nFirewall setup and monitoring successfully"



