# 16S Hydroponic Watersources.

## Overview
My project will analyze paired-end 16S rRNA sequencing data from hydroponic water-source samples from reverse osmosis water, well and more. The goal is to characterize bacterial communities within these sources and compare composition among sources. The dataset I was provided is 2.8 gb, 236 fastq files being 118 paired IDs. Each sample has a r1 and r2 and the data is already stored at OSC. This data comes from unanalyzed data from a previous masters student of Dr. Benitez Ponce. 

### Links and Documentation
[ampliseq 3.1.0](https://nf-co.re/ampliseq/3.1.0)

### Raw Data files
sample reads / data files can be found at: `/fs/ess/PAS1548/FGG_GH_experiments/Demultiplexed_GHexp/16S/16S_Watersources`
- _I copy these files into the `data/` directory as the default location_

## Research Objective

- Characterize microbial community composition.
- Develop a reproducible sequencing data analysis workflow.
- Generate interpretable reports and visualizations.

## Project Structure

```text
FP/
├── data
├── doc
│   └── proposal.md
├── metadata
│   └──samplesheet.tsv
├── results/
├── nextflow_logs/
├── sbatch_logs/
├── scripts/
│   ├── generate_samplesheet.sh
│   ├── pipeline.sh
├── .gitignore
├── protocol.md
├── Quarto_doc.qmd
└── README.md
```

| File | Description |
|---|---|
| `generate_samplesheet.sh` | creates sample sheet from specified data directory |
| `pipeline.sh` | Setup and Execute nf-core/ampliseq |
| `samplesheet.tsv` | Displays sample id and associated reads |
| `nextflow_logs/` | Stores nextflow generated files |
| `sbatch_logs` | Store the sbatch output files |
| `results/` | Stores generated analysis results |
| `data/` | Stores input data |
| `metadata/` | Stores sample sheet |
| `Quarto_doc.qmd` | Generates pipeline visualization|

## Workflow

1. Configure pipeline.
2. Setup Nextflow.
3. Run ampliseq.
4. Visualize with Quarto

## Input Data

The pipeline accepts a samplesheet.tsv that is sample ids and reads.

## Output Data

Nextflow- summary, report, data tables, phyloseq.rmd 
Quarto- html visualization of phyloseq.rmd data

## AI usage

Used AI in assisting in the creation of generate samplesheet and Quarto_doc. Both needed adjustments based off AI generated template. Used ChatGPT for both. 