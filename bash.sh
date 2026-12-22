#!/usr/bin/bash
#
# read -p "enter a filename>>> " filename
#
# if [ -z "$filename" ]; then
#   echo "No filename given"
#   exit 1
# fi
#
# if [ ! -e "$filename" ]; then
#   echo "File does not exist"
#   exit 1
# fi
#
# if [ -d "$filename" ]; then
#   echo "It's a dir"
# elif [ -x "$filename" ]; then
#   echo "executable"
# elif [ -f "$filename" ]; then
#   echo "regular file (success)"
# else
#   echo "unknown type"
# fi

# read -p "enter yes or no." inp
#
# case $inp in
# y* | Y*)
#   echo "yes"
#   ;;
# n* | N*)
#   echo "no"
#   ;;
# esac
#
#

for filename in $(ls -a); do
  if [ -d $filename ]; then
    echo "a directory-> $filename"
  elif [ -f $filename ]; then
    echo "a file-> $filename"
  else
    echo "unknown filetype -> $filename"
  fi
done

i=0
while [ $i -lt 100 ]; do
  i=$((i + 1))
  echo "i=$i"
done

declare -i num1=0
declare -i num2=0

function my_add() {
  declare -i sum
  sum=$num1+$num2
  return $sum
}

read -p "enter 2 nums >>> " num1 num2
my_add $num1 $num2
echo "result: $?"

