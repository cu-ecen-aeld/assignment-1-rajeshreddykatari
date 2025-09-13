#!/bin/sh

if [ $# -ne 2 ]; then
    echo "Error: Two arguments required: <writefile> <writestr>"
    exit 1
fi

writefile="$1"
writestr="$2"

dirpath=$(dirname "$writefile")

mkdir -p "$dirpath" || { echo "Error: Could not create directory '$dirpath'"; exit 1; }

echo "$writestr" > "$writefile" || { echo "Error: Could not write to file '$writefile'"; exit 1; }

exit 0