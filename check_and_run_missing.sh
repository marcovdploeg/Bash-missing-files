#!/bin/bash
# This script checks if there are any missing files in the output directory.
# If there are any missing files, it will create the files to fix this.
N_files=$1

for (( i=0; i<$N_files; i++ )); do
    # Check if the file already exists
    filename="./output_files/file_$i.txt"
    if [ ! -f $filename ]; then
        echo "Fixing missing file $i"
        touch $filename
        echo "I'm file number $i! Sorry I was late to the party!" >> $filename
    fi
done