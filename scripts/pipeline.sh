#!/bin/bash
set -euo pipefail

# variables
nextflow_profile="$1"
input_dir="$2"
FW_primer="$3"
RV_primer="$4"
outdir="$5"

# navigate to log output directory
cd nextflow_logs

# pull and run ampliseq from nextflow
nextflow run nf-core/ampliseq \
   -profile "$nextflow_profile" \
   --input "$input_dir" \
   --primer_fwd "$FW_primer" \
   --primer_rev "$RV_primer" \
   --outdir "$outdir" \
