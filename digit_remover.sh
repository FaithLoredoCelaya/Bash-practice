#!/bin/bash

file=$1

new_name=$(echo "$file" | sed -e 's/[0-9]//g')

if [ -e "$new_name" ]; then
	echo "Cannot create $new_name, it already exists"
	exit 1
fi

cp "$file" "$new_name"

