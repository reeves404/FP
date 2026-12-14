# Protocol
**All commands are intended to be ran from the project root**
## Step one: Generate sample sheet for input data
- *input_dir*: input directory can optionally be passed as an argument in the command line 
the default input directory if not specified is `/fs/ess/PAS3493/people/reeves404/FP/data/16S_Watersources` (defined in *generate_samplesheet.sh*)
- *samplesheet*: output directory can optionally be passed as an argument in the command line 
the default output directory if not specified is `/fs/ess/PAS3493/people/reeves404/FP/metadata/samplesheet.tsv` (defined in *generate_samplesheet.sh*)

```bash
bash scripts/generate_samplesheet.sh $input_dir $samplesheet
```
or
- variables can be configured within `generate_samplesheet.sh` if not passing them as arguments 
```bash
bash scripts/generate_samplesheet.sh 
```
## Step two: Run nextflow/ampliseq pipeline
- *nextflow_profile*: nextflow profile can optionally be passed as an argument in the command line 
the default nextflow profile if not specified is `apptainer` (defined in *pipeline.sh*)
- *sbatch_account*: sbatch account can optionally be passed as an argument in the command line 
the default sbatch account if not specified is `--account=PAS3493` (defined in *pipeline.sh*)
- *samplesheet*: samplesheet can optionally be passed as an argument in the command line 
the default samplesheet if not specified is `/fs/ess/PAS3493/people/reeves404/FP/metadata/samplesheet.tsv` (defined in *pipeline.sh*)
- *FW_primer*: forward primer can optionally be passed as an argument in the command line 
the default forward primer if not specified is `GTGYCAGCMGCCGCGGTAA` (defined in *pipeline.sh*)
- *RV_primer*: reverse primer can optionally be passed as an argument in the command line 
the default reverse primer if not specified is `GGACTACNVGGGTWTCTAAT` (defined in *pipeline.sh*)
- *outdir*: output directory can optionally be passed as an argument in the command line 
the default output directory if not specified is `/fs/ess/PAS3493/people/
reeves404/FP/results` (defined in *pipeline.sh*)
- *mode*: mode can optionally be passed as an argument in the command line 
the default mode if not specified is full. (defined in *pipeline.sh*)
- *apptainer_cache*: apptainer cache directory can optionally be passed as an argument in the command line 
the default cache directory if not specified is the project directory. (defined in *pipeline.sh*)

```bash
sbatch --account=PAS3493 scripts/pipeline.sh $nextflow_profile $sbatch_account $samplesheet $FW_primer $RV_primer $outdir $mode $apptainer_cache
```
or
- variables can be configured within `pipeline.sh` if not passing them as arguments 
```bash
sbatch --account=PAS3493 scripts/pipeline.sh 
```

## Step three: Visualize
```bash
quarto render Quarto_doc.qmd
```
using the "live preview" vscode extension, you can visualize the quarto generated html file
