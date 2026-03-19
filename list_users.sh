#!/bin/bash

# Loop through each user on the system
while IFS=: read -r username _ _ _ homedir _; do
    # Print username and home directory path
    echo "$username:$homedir"
done < /etc/passwd