#!/bin/bash
#SBATCH --job-name=Reeves_FP_fast
#SBATCH --account=PAS3493
#SBATCH --mail-user=reeves404@osu.edu
#SBATCH --mail-type=END,FAIL
#SBATCH --time=2-00:00:00
#SBATCH --mem=16G
#SBATCH --cpus-per-task=4
#SBATCH --outdir=/fs/ess/PAS3493/people/reeves404/FP/sbatch_logs/fast-%j.out

# Submit from the OSC terminal with: sbatch FP_fast.sh
# Optional: sbatch FP_fast.sh tables   (skips QIIME2 if doing downstream work in R)
# Use this analysis only if independent ASV inference and SILVA fit the project.
set -euo pipefail

# variables
project='../' # Project directory (used relative path per instructions)
nextflow_profile="${1:-apptainer}" # Nextflow profile to use (apptainer or singularity)
samplesheet="${2:-$project/metadata/samplesheet.tsv}" # Path to the samplesheet (default: $project/metadata/samplesheet.tsv)
FW_primer="${3:-GTGYCAGCMGCCGCGGTAA}" # Forward primer sequence (default: GTGYCAGCMGCCGCGGTAA)
RV_primer="${4:-GGACTACNVGGGTWTCTAAT}" # Reverse primer sequence (default: GGACTACNVGGGTWTCTAAT)
job=${SLURM_JOB_ID:?Submit this file with sbatch} 
outdir="${5:-$project/results/results_fast_$job}" # Output directory for results (default: $project/results/results_fast_$job)
nextflow_dir="$project/nextflow_logs" # Directory for nextflow logs (default: $project/nextflow_logs)
mode=${6:-full} # Mode of analysis: full (default) or tables (skips QIIME2)
apptainer_cache="${7:-$nextflow_dir}" # Apptainer cache directory (default: $nextflow_dir)

# Verify mode that is set
case "$mode" in
    full) extras=() ;;
    tables) extras=(--skip_qiime) ;;
    *) echo 'Expected full or tables as mode.' >&2; exit 2 ;;
esac

# Verify that the samplesheet exists and is not empty
[[ -s "$samplesheet" ]] || { echo "Missing or empty sample samplesheet: $samplesheet" >&2; exit 1; }   

# Load and configure nextflow
module load nextflow/26.10.2
cd "$nextflow_dir"
mkdir -p "$outdir"
config="$outdir/nextflow.config"

# Do not replace the existing nextflow.config. Keep the original Apptainer cache.
cat > "$config" <<'CONFIG'
apptainer.cacheDir = '$apptainer_cache'
process {
    executor = 'slurm'
    clusterOptions = '--account=PAS3493'
    withName: 'NFCORE_AMPLISEQ:AMPLISEQ:DADA2_DENOISING' {
        cpus = 20
        memory = { 40.GB * task.attempt }
    }
}
CONFIG

# Run nextflow with the specified parameters
echo "Results: $outdir"
echo "Log: $outdir/nextflow.log"
echo "Mode: $mode. DADA2 independent inference. Taxonomy: SILVA 144."
nextflow -log "$outdir/nextflow.log" run nf-core/ampliseq \
    -r 3.1.0 -profile "$nextflow_profile" -c "$config" -ansi-log false \
    --input "$samplesheet" \
    --primer_fwd "$FW_primer" \
    --primer_rev "$RV_primer" \
    --binned_quality '2,9,20,34' \
    --sample_inference independent \
    --dada_ref_taxonomy 'silva=144' \
    --outdir "$outdir" "${extras[@]}"

echo "Nextflow finished. Check ASV counts and taxonomy in $outdir/dada2/"
