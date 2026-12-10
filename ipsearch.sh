#!/bin/bash

cat /etc/hosts | while read ip name
do
        real_ip=$(nslookup "$name" | grep 'Address:' | tail -n +2 | head -n 1 | awk '{print $2}')
        if [ "$real_ip" != "$ip" ]; then
            echo "Bogus IP for $name in /etc/hosts!"
        fi
done
# Mihai
