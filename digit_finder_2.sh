#!/bin/bash

count=1

for item in *[0-9]*; do

if [ -f "$item" ]; then
	echo "$count. $item"
	count=$((count+1))
fi
done 
