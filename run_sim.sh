#!/bin/bash
# This script is used to simulate running simulations.
# It does so by simply creating (mostly empty) files in the output directory.
# However, it will randomly fail to create some of the files.
N_files=$1
fail_percent=$2

mkdir -p ./output_files

for (( i=0; i<$N_files; i++ )); do
    # Check if we should fail; RANDOM % 100 is a random number between 0 and 99
    if (( $RANDOM % 100 < $fail_percent )); then
        echo "Failure for file $i"
        continue
    fi

    # Create file if not failed
    touch ./output_files/"file_$i.txt"
    echo "I'm file number $i!" >> ./output_files/"file_$i.txt"
done

echo "Completed $N_files simulations."