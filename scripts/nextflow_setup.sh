#!/bin/bash -l
set -euo pipefail

# constant variables
apptainer_cache="$1"

# make directory for nextflow output and logs
mkdir -p nextflow_logs

# go into nextflow logs directory
cd nextflow_logs

# load nextflow module 
module load nextflow/26.10.2

# create nextflow config file
touch nextflow.config

# add apptainer cache path to nextflow config file
echo "apptainer.cacheDir = '$apptainer_cache'" >> nextflow.config


