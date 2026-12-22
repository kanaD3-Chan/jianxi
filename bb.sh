#!/usr/bin/bash

read -p "enter a filename>>> " filename

if [ -e "$filename" ]; then
  cat -- "$filename"
else
  touch -- "$filename"
  read -p "file not exist, enter your content>>> " content
  echo "$content" > "$filename"
  echo "file created."
fi
