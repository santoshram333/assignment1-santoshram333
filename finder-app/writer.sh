#!/bin/sh

if [ $# -ne 2 ]; then
echo "error: two arguments required"
echo "usage: $0 <writefile> <writestr>"
exit 1
fi

writefile="$1"
writestr="$2"

dirpath=$(dirname "$writefile")


mkdir -p "$dirpath" || {
echo "error: could not create dir path"
exit 1
}

echo "$writestr" > "$writefile" || {
echo "error: could not write to file"
exit 1
}

exit 0


