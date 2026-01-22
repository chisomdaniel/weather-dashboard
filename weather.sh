#!/bin/bash

check_city_and_display() {
	url="https://wttr.in/{$1}?format=j1"

	response=$(curl -s "$url")

	if [ -z "$response" ]; then
		echo "Invalid city, enter a valid city name"
		return 9
	fi

	if [ $? -ne 0 ]; then
		echo "Request failed, please try again"
		return 9
	fi

	# parse request
	temp_c=$(echo "$response" | grep -o '"temp_C": "[^"]*"' | cut -d'"' -f4)
	condition=$(echo "$response" | grep -o '"value": "[^"]*' | head -n1  | cut -d'"' -f4)
	humidity=$(echo "$response" | grep -o '"humidity": "[^"]*"' | cut -d'"' -f4)
	windSpeed=$(echo "$response" | grep -o '"windspeedKmph": "[^"]*"' | cut -d'"' -f4)
	city=$(echo "$response" | grep -o '"value": "[^"]*' | head -n3 | tail -n1  | cut -d'"' -f4)

	echo === Weather Information ===
	echo City: $city
	echo "Temperature: $temp_c°C"
	echo Condition: $condition
	echo Humidity: "$(echo $humidity | head -n1 | cut -d' ' -f1)%"
	echo Wind Speed: $(echo $windSpeed | cut -d' ' -f1) km/h
	echo
	echo ===========================
}

count=1

while true; do
	read -p "Enter the name of a city. check: $((count))/3  (enter q to quit): " city

	if [ "$city" = "q" ] ; then
		exit 0
	fi

	if [ -z "$city" ] ; then
		echo "Enter the name of a city"
		continue
	fi

	check_city_and_display "$city"
	if [ $? -eq 9 ] ; then
		continue
	fi

	if [ "$((++count))" -gt 3 ] ; then
		echo "Maximum checks reached. 3/3"
		exit 0
	fi

	read -p "Check another city? (y/n) " answer
	if [ "$answer" = "y" ] ; then
		continue
	else
		exit 0;
	fi
done



