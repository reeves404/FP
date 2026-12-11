#!/bin/bash
set -euo pipefail
#used AI to help with this script

# variables
input_dir="${1:-/fs/ess/PAS3493/people/reeves404/FP/data/16S_Watersources}"
ss_output_dir="/fs/ess/PAS3493/people/reeves404/FP/metadata"
ss_output_filename="samplesheet.tsv"
samplesheet="${2:-$ss_output_dir/$ss_output_filename}"

shopt -s nullglob

# Find forward reads
files=(
    "$input_dir"/*_R1.fastq.gz
    "$input_dir"/*_R1_001.fastq.gz
    "$input_dir"/*_R1.fq.gz
    "$input_dir"/*_R1_001.fq.gz
)

# Temporary output file
tmp=$(mktemp "${samplesheet}.XXXXXX")
trap 'rm -f "$tmp"' EXIT

# Write TSV header
printf "sample\tfastq_1\tfastq_2\n" > "$tmp"

# Track sample identifiers
count=0

for forward in "${files[@]}"; do

    filename=$(basename "$forward")

    # Extract sample ID and construct reverse filename
    suffix="${filename##*_R1}"
    sample="${filename%_R1*}"
    reverse="$input_dir/${sample}_R2${suffix}"

    # Append sample to TSV
    printf "%s\t%s\t%s\n" \
        "$sample" "$forward" "$reverse" >> "$tmp"

    count=$((count + 1))

done

# Publish completed sample sheet
mv "$tmp" "$samplesheet"

echo "Sample sheet created: $samplesheet"
echo "Total samples: $count"

