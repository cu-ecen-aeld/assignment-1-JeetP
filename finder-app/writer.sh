#!/bin/sh

if [ $# -ne 2 ]; then
	echo "2 arguments required"
	exit 1
fi

writefile=$1
writestr=$2

dir=$(dirname "$writefile")
mkdir -p "$dir" || {
	echo "Error creating file"
	exit 1
}
echo "$writestr" > "$writefile" || {
	echo "error writing content"
	exit 1
}
