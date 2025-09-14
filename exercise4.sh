#!/bin/bash

string=$1

start=3
end=7

if [[ -z "$string" ]]; then
echo "Вы не ввели строку"
exit 1
fi

substring=$(echo "$string" | cut -c"$start"-"$end")

echo "$substring"

#delete

left=$(echo "$string" | cut -c1-$((start-1)))

right=$(echo "$string" | cut -c$((end+1))-)

resultd="$left$right"

echo "$resultd"