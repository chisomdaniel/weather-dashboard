#!/bin/bash

echo "=== System Information ==="
echo 'Date & Time:' "$(date)"
echo "Username: $(whoami)"
echo "Current Directory: $(pwd)"
echo "Home Directory:" ~
echo "Files in Current Dir: $(ls | wc -l)"
echo
echo "=============================="
echo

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

