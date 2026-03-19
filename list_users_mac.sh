#!/bin/bash

# Get list of users and their home directories using dscl
user_list=$(dscl . -list /Users | grep -v '^_' | while read user; do printf "%s:%s\n" "$user" "$(dscl . -read "/Users/$user" NFSHomeDirectory | awk '{print $NF}')"; done)

# Print the list of users and their home directories
echo "$user_list"