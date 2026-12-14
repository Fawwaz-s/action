#!/bin/bash

tries=0

while [ "$tries" -lt 5 ]
do
    echo "=== Security Check ==="
    if read -rs -t 10 -p "Pass: " pin; then
        printf '\n'
        echo "Scanning your outfit..."
        if [[ "$pin" == "Marco" ]]; then
            echo "Access Granted."
            echo "Welcome to the party"
            break
        else
            echo "Nope. Please leave"
        fi
    else
        printf '\n'
        echo "Your outfit will bum everyone out, so no!"
    fi
    tries=$((tries + 1))
done

if [ "$tries" -ge 5 ]; then
    echo "Too many attempts. Goodbye."
fi
