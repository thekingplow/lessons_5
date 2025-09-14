#!/bin/bash

filename=$1 
newxt=$2 
if [[ -z "$filename" || -z "$newxt" ]]; then 
echo "Не все параметры заданы" 
exit 1 
fi 

shopt -s nullglob
files=("$filename".*)
if [[ ${#files[@]} -eq 0 ]]; then
    echo "Файлы с именем '$filename' не найдены "
    exit 1
fi

for file in "$filename".*; do 
mv -- "$file" "${file%.*}.$newxt" 
done 
