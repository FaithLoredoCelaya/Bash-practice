#!/bin/bash

start=0

if [[ $1 = 'U' || $1 = 'u' ]]; then
	start=1
elif [[ $1 = 'G' || $1 = 'g' ]]; then 
	start=4
elif [[ $1 = 'O' || $1 = 'o' ]]; then
	start=7
fi

for f in *; do
	if [[ -d "$f" ]]; then
		continue
	fi
	perms=$(ls -l "$f" | cut -c2-10)
	rwx=$(echo "$perms" | cut -c"$start"-$((start +2)))
	base=$(echo "$f" | cut -d '.' -f1)
	ext=$(echo "$f" | cut -d '.' -f2)
	new="${base}_${rwx}.${ext}"

	if [[ "$rwx" != "---" ]]; then
		if cp "$f" "$new"; then
			echo "Created ${new} "
		fi
	fi
done
