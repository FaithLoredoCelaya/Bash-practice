#!/bin/bash

file=$1

count=$(grep -c "abc" "$file")

echo "$file has $count lines that contain abc"
