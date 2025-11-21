#!/bin/bash

URL="http://localhost"
INTERVAL=3

GREEN="\e[32m"
RED="\e[31m"
YELLOW="\e[33m"
RESET="\e[0m"

while true; do
    STATUS=$(curl -s -o /dev/null \
        --connect-timeout 1 \
        --max-time 2 \
        -w "%{http_code}" "$URL")

    TIME=$(date +"%H:%M:%S")

    if [[ "$STATUS" == "200" ]]; then
        echo -e "[$TIME] ${GREEN}Alive (HTTP $STATUS)${RESET}"
    elif [[ "$STATUS" == "000" ]]; then
        echo -e "[$TIME] ${RED}DOWN (No response / Timeout)${RESET}"
    else
        echo -e "[$TIME] ${YELLOW}Error (HTTP $STATUS)${RESET}"
    fi

    sleep $INTERVAL
done
