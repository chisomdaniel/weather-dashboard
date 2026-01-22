# Weather and System Info Dashboard
This scripts displays different useful info a system user might need. It includes a nice UI and menu dashboard to allow the user select the desired information they require.

## USAGE
1. Run the `dashboard.sh` script
```
./dashboard.sh
```

2. Select the desired info by inputing a valid menu number
3. Enter `4` to exit.

### You can also run the script separately:
- Get Weather info
```
./weather.sh
```
Example output: 
```
Enter the name of a city. check: 1/3  (enter q to quit): ikeja
=== Weather Information ===
City: Ikeja
Temperature: 33°C
Condition: Partly cloudy
Humidity: 52%
Wind Speed: 11 km/h

===========================
Check another city? (y/n) n
```
  
- Get System Info
```
./sysinfo.sh
```
Example output:
```
=== System Information ===
Date & Time: Thu Jan 22 13:13:58 WAT 2026
Username: daniel
Current Directory: /home/daniel/Code/rise-academy/assignment/weather-dashboard
Home Directory: /home/daniel
Files in Current Dir: 5

==============================

=== Network Information ===
Hostname: daniel-computer
Google IP: 108.177.122.102
Internet Status: Not Connected

==============================
```

## Challenges faced
- Parsing the input to get the specific value needed proved a bit challenging
- I overcame this using a trial and error method by running the commands on my shell first before writing the code in the script.

