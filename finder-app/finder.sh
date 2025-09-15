#!/bin/sh

if [ $# -lt 2 ]; then
	echo "No or very few argument found"
       	exit 1
fi
filesdir=$1
searchstr=$2
if [ -d $1 ]; then
	echo "Not a directory"
	exit 1
fi

file=$(find $1 2>/dev/null |wc -l)
match=$(grep $2 file 2>/dev/null | wc -l)
echo "The number of files are $file and the number of matching lines are $match"
