#!/bin/bash
printf " " > /home/abhiraj/Bash_script_project/network_security/log_files/devices_log.txt
devices_in_LAN=$( arp -a | grep -w 'ether' | cut -d ' ' -f2,4 | tr -d '()')
ip_of_local=$(hostname --all-ip-addresses)
lan_network="${ip_of_local:0:11}1/24"

printf "LAN Network: $lan_network\n"
printf "IP of local device: $ip_of_local\n"
printf "$devices_in_LAN\n" > /home/abhiraj/Bash_script_project/network_security/log_files/live_devices.txt

file1=/home/abhiraj/Bash_script_project/network_security/log_files/live_devices.txt
lines_in_file1=$(cat $file1)
for line in $lines_in_file1
	do
		mac_address="$line" 
		printf "$mac_address\n" >> /home/abhiraj/Bash_script_project/network_security/log_files/devices_log.txt
	done
awk 'NR % 2 == 0' /home/abhiraj/Bash_script_project/network_security/log_files/devices_log.txt > /home/abhiraj/Bash_script_project/network_security/log_files/mac_log.txt


#sudo nmap -F $b | grep "Nmap scan\|MAC Address" 

#sudo nmap -F $b | grep "Nmap scan\|MAC Address" 
#sudo nmap -F $b | grep "MAC Address" | cut -d " " -f 3-8
