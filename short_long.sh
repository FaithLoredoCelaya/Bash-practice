#!/bin/bash

if [ -e "$1" ] && [ -r "$1" ]; then
	base=$(echo "$1" | cut -d'.' -f1)
	ext=$(echo "$1" | cut -d'.' -f2)

	while read line; do
		short=""
		long=""

		for word in $line; do
			if [[ ${#word} -lt 5 ]]; then
				short="$short$word "
			elif [[ ${#word} -gt 5 ]]; then
				long="$long$word "
			fi
		done

		echo "${short}" >> "${base}.short.${ext}"
		echo "${long}" >> "${base}.long.${ext}"
	done < "$1"

else
	echo "$1 is bad!" >&2
	exit 1
fi
