#!/bin/bash

system_info() {
	echo "=== System Information ==="
	echo 'Date & Time:' "$(date)"
	echo "Username: $(whoami)"
	echo "Current Directory: $(pwd)"
	echo "Home Directory:" ~
	echo "Files in Current Dir: $(ls | wc -l)"
	echo
	echo "=============================="
	echo
}

network_info() {
	ping -c 1 "google.com" > /dev/null
	if [ $? -eq 0 ]; then
        	text='Connected'
	else
        	text='Not Connected'
	fi

	echo "=== Network Information ==="
	echo "Hostname: $(hostname)"
	echo "Google IP: $(nslookup google.com | grep "Address" | head -n3 | tail -n1 | awk '{print $2}')"
	echo "Internet Status: $text"
	echo
	echo "=============================="
}

while true; do
	echo ==============================
	echo     SYSTEM DASHBOARD
	echo ==============================
	echo 1. Check Weather
	echo 2. View System Info
	echo 3. View Network Info
	echo 4. Exit
	echo ==============================
	echo
	read -p "Enter choice (1-4): " choice

	# using a while loop to give it a nice UI when invalid inputs are inputed
	while true; do
		if [ -z "$choice" ] || ! [[ "$choice" =~ ^[0-9]+$ ]] || [ "$choice" -lt 1 ] || [ "$choice" -gt 4 ]; then
			read -p "Invalid input. Enter a number between 1-4: " choice
			continue
		else
			break
		fi
	done

	case $choice in
		1)
			./weather.sh
			;;
		2)
			system_info
			;;
		3)
			network_info
			;;
		4)
			echo "Goodbye!"
			exit 0
			;;
	esac

	read -p "Press Enter to continue..."
done

