# Protocol
- Step 1: Generate samplesheet as input for nextflow
```bash
sbatch --account=PAS3493 ./scripts/generate_samplesheet.sh $samplesheet_input $ss_output_dir/$ss_output_filename
```
- Step 2: Run nextflow pipeline with SBATCH
```bash
sbatch --account=PAS3493 ./scripts/pipeline.sh
```
