#!/bin/sh

if [ $# -ne 2 ]; then
	echo "No or very few argument found"
       	exit 1
fi
filesdir=$1
searchstr=$2
if [ -d $filesdir ]; then
	file=$(find $filesdir -type f 2> /dev/null |wc -l)
	match=$(grep -r $searchstr $filesdir 2> /dev/null | wc -l)
	echo "The number of files are $file and the number of matching lines are $match"
else	
	echo "Not a directory"
	exit 1
fi
