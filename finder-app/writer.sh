#!/bin/bash
Path=$1
if [[ -z $1 || -z $2 ]]; then
echo "Enter complete run time values"
exit 1
else
mkdir -p "$(dirname $1)" && touch $1 && echo $2 > $1
if [ ! -f $1 ]; then 
echo "File couldn't be created"
exit 1
fi 
fi
