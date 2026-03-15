#!/bin/bash

# used a variable to store the service name called nginx.
service_name="nginx"

# asking the user if they want to check the status of nginx
echo "Do you want to check the status? (y/n)"

# took input from the user as yes or no
read answer

# condition based on user's input 
if [ "$answer" == "y" ]

   then

# condition where systemctl check the status and grep the secong row, and awk to get second column
   status=$(systemctl status "$service_name" | grep "Active:" | awk "{print $2}")

# service status is active then echo the output as active else inactive
    if [ "$status" == "Active" ]
      then
        echo "${service_name} is ${status}"
      else
        echo "${service_name} is ${status}"
    fi

# if user mentioned "n" then just echo the output as skipped.

elif [ "$answer" == "n" ]
   then
   echo "Skipped"

fi
