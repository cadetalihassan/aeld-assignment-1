#!/bin/bash
if [[ -z $1 || -z $2 ]]; then
echo "Please enter the run time values\n"
exit 1
elif [ ! -d $1 ]; then
printf "%s is not a directory\n" $1
exit 1
else
x=$(find $1 -type f | wc -l)
y=$(grep -r $2 $1 | wc -l)
printf "The number of files are %d and the number of matching lines are %d\n" $x $y	 
fi
