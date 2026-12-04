#!/bin/bash
set -euo pipefail

# variables
samplesheet_input="/fs/ess/PAS1548/FGG_GH_experiments/Demultiplexed_GHexp/16S/16S_Watersources"
ss_output_dir="/fs/ess/PAS3493/people/reeves404/FP/metadata"
ss_output_filename="samplesheet.tsv"

# generate sample sheet
sbatch --account=PAS3493 ./scripts/generate_samplesheet.sh $samplesheet_input $ss_output_dir/$ss_output_filename

# setup and run nextflow with SBATCH 
sbatch --account=PAS3493 ./scripts/pipeline.sh