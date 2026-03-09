#!/bin/bash

echo "enter content for first file:"
read content1
echo "$content1" >file1.txt
echo "enter content for second file:"
read content2
echo "$content2" >file2.txt
echo "files created:file1.txt and file2.txt"
if cmp -s file1.txt file2.txt;then
echo "files are identical.deleting file2.txt"
rm file2.txt
else
echo "files are different.both files are kept"
fi

