#!/bin/bash

if [ "$1" ]; then
count=$1
else
count=1
fi

for f in *; do
	if [ -f "$f" ]; then
		if [[ "$f" == *.* ]]; then
			base=$(echo "$f" | cut -d'.' -f1)
			ext=$(echo "$f" | cut -d'.' -f2)

			newName="${base}_${count}.${ext}"

			count=$((count + 1))
			
			if cp "$f" "$newName"; then
				echo "Created $newName"
			fi
		fi
	fi

done
