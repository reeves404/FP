#!/bin/bash
set -euo pipefail

# variables
nextflow_profile="apptainer"
input_dir="../samplesheet.tsv"
FW_primer="TGGAGAGTTTGATCCTGGCTCAG"
RV_primer="GGTTACCTTGTTACGACTT"
outdir="../../results"

# apptainer_cache='/fs/ess/PAS3493/share/nxf-containers'
apptainer_cache='./'

# setup nextflow
./nextflow_setup.sh ${apptainer_cache}

# run ampliseq pipeline
./pipeline.sh ${nextflow_profile} ${input_dir} ${FW_primer} ${RV_primer} ${outdir}
