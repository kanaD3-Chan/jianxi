#!/usr/bin/bash

function create_file() {
  touch -- "$1"
  exit 0
}

if [ -d "$HOME/test" ]; then
  cd "$HOME/test"

  for i in 1 2 3; do
    read -p "enter a filename that is not exist>>> " filename
    if [ -e "$filename" ]; then
      echo "$((3 - i)) times left. try another filename."
    else
      create_file "$filename"
    fi
  done
  exit 1
else
  read -p "$HOME/test not exist. create this dir? [y/n]> " op
  case $op in
  y* | Y*)
    mkdir "$HOME/test"
    cd "$HOME/test"
    ;;
  n* | N*)
    exit 0
    ;;
  *)
    exit 1
    ;;
  esac
fi
