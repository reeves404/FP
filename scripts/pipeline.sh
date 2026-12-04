#!/bin/bash
set -euo pipefail

# variables
nextflow_profile="apptainer"
samplesheet="/fs/ess/PAS3493/people/reeves404/FP/metadata/samplesheet.tsv"
FW_primer="TGGAGAGTTTGATCCTGGCTCAG"
RV_primer="GGTTACCTTGTTACGACTT"
outdir="/fs/ess/PAS3493/people/reeves404/FP/results"

# apptainer_cache='/fs/ess/PAS3493/share/nxf-containers'
nextflow_dir='/fs/ess/PAS3493/people/reeves404/FP/scripts/nextflow_logs'

# function to setup nextflow
setup_nextflow() {
    # make directory for nextflow output and logs
    mkdir -p $nextflow_dir

    # go into nextflow logs directory
    cd $nextflow_dir

    # load nextflow module 
    module load nextflow/26.10.2

    # create nextflow config file
    touch nextflow.config

    # add apptainer cache path to nextflow config file
    echo "apptainer.cacheDir = '$nextflow_dir'" >> nextflow.config

    # configure nextflow to run jobs with slurm
    echo "process.executor = 'slurm'" >> nextflow.config
}

run_nextflow() {
    # pull and run ampliseq from nextflow
    nextflow run nf-core/ampliseq \
    -r 3.1.0 \
    -profile "$nextflow_profile" \
    --input "$samplesheet" \
    --primer_fwd "$FW_primer" \
    --primer_rev "$RV_primer" \
    --outdir "$outdir" 
}

setup_nextflow
run_nextflow