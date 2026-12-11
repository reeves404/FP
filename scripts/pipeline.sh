#!/bin/bash
set -euo pipefail

#SBATCH: --job-name=Reeves_FP_pipeline
#SBATCH: --account=PAS3493
#SBATCH: --mail-user=reeves404@ohio.edu
#SBATCH: --mail-type=END,FAIL
#SBATCH: --time=24:00:00
#SBATCH: --mem=16G
#SBATCH: --cpus-per-task=4
#SBATCH: --output=/fs/ess/PAS3493/people/reeves404/FP/sbatch_logs/%j.out

# variables
nextflow_profile="${1:-apptainer}"
sbatch_account="${2:---account=PAS3493}"
samplesheet="${3:-/fs/ess/PAS3493/people/reeves404/FP/metadata/samplesheet.tsv}"
FW_primer="${4:-GTGYCAGCMGCCGCGGTAA}"
RV_primer="${5:-GGACTACNVGGGTWTCTAAT}"
outdir="${6:-/fs/ess/PAS3493/people/reeves404/FP/results}"

# apptainer_cache='/fs/ess/PAS3493/share/nxf-containers'
nextflow_dir='/fs/ess/PAS3493/people/reeves404/FP/nextflow_logs'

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
    echo "apptainer.cacheDir = '$nextflow_dir'" > nextflow.config

    # configure nextflow to run jobs with slurm
    echo "process.executor = 'slurm'" >> nextflow.config
    
    # configure nextflow to use the specified sbatch account
    echo "process.clusterOptions = '$sbatch_account'" >> nextflow.config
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