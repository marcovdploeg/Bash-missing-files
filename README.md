# Bash script for missing files

This repository contains Bash scripts mimicking a situation I had to deal with during a project once.
First, a script "runs simulations", meaning it creates (mostly empty) files that are supposed to be the output.
However, sometimes the "simulation" will randomly fail, so that the corresponding output file is not created.
A second script then locates which files are missing, and "reruns simulations" to fix this, meaning the missing 
files are created properly now.

The scripts can be run using e.g.

	bash run_sim.sh 100 10

	bash check_and_run_missing.sh 100

where 100 files are created in the output_files directory, and which will fail about 10% of the time.
