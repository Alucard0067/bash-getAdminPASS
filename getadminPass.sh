#!/bin/bash

correct_login="admin"
correct_pass="12345"
attempts=3
logfile="auth.log"
block_time=10

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

echo "Инициализация..."
sleep 0.5
echo "Подключение..."
sleep 0.5
echo "Готово."
echo

if [ "$1" != "$correct_login" ]; then
    echo -e "${RED}ыускуе${NC}"
    echo "$(date) WRONG LOGIN: $1" >> $logfile
    exit 1
fi

while [ $attempts -gt 0 ]
do
    read -s -p "Введите пароль: " pass
    echo

    if [ "$pass" = "$correct_pass" ]; then
        echo -e "${GREEN}gl0kayakyzdr@${NC}"
        echo "$(date) SUCCESS LOGIN: $1" >> $logfile
        exit 0
    else
        attempts=$((attempts-1))
        echo -e "${RED}ыускуе (осталось попыток: $attempts)${NC}"
        echo "$(date) WRONG PASS: $1" >> $logfile
        sleep 0.5
    fi
done

echo -e "${RED}Система заблокирована на $block_time секунд.${NC}"
echo "$(date) BLOCKED: $1" >> $logfile
sleep $block_time