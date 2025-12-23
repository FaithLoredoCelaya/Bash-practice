#!/bin/bash

file=$1

perms=$(ls -l "$file" | cut -c2-10)

echo "$file has perms $perms"
