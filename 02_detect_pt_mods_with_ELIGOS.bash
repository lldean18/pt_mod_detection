#!/bin/bash
# Laura Dean
# 16/12/26

# script to detect pt modifications with the ELIGOS tool



##  # install software
module load singularity/3.8.5
##  cd /gpfs01/home/mbzlld/software_bin/singularity
##  singularity build eligos2.sif docker://piroonj/eligos2:latest
source $HOME/.bash_profile
conda activate samtools1.24

OUTDIR=/gpfs01/home/mbzlld/data/bryant/Maria_1/eligos
mkdir -p $OUTDIR
cd $OUTDIR

REFERENCE=~/data/bryant/photorhabdus_assembly/polypolish/323630L_Photorhabduskhanii_polished.fna
REGIONS=.bed
TEST=barcode15
CONTROL=barcode03

# Run ELIGOS
singularity exec /gpfs01/home/mbzlld/software_bin/singularity/eligos2.sif eligos2 -h

## Index reference sequence
samtools faidx yeast.S288C.genome.fa.gz

# Run ELIGOS to compare between samples
singularity exec /gpfs01/home/mbzlld/software_bin/singularity/eligos2.sif eligos2 pair_diff_mod \
    -tbam /gpfs01/home/mbzlld/data/bryant/Maria_1/bams/${TEST}_map_$(basename ${REFERENCE%.*}).bam \
    -cbam /gpfs01/home/mbzlld/data/bryant/Maria_1/bams/${CONTROL}_map_$(basename ${REFERENCE%.*}).bam \
    -reg $REGIONS \
    -ref $REFERENCE \
    -t $SLURM_CPUS_PER_TASK \
    --pval 0.001 \
    --oddR 1.2 \
    --esb 0 \
    --prefix $(basename ${REFERENCE%.*}) \
    -o $(basename ${REFERENCE%.*})

# Extract potential base A modified using eligos2 filter and filter out homopolymer sequence
singularity exec /gpfs01/home/mbzlld/software_bin/singularity/eligos2.sif eligos2 filter \
    -i $(basename ${REFERENCE%.*})/$(basename ${REFERENCE%.*}).txt \
    --homopolymer \
    --esb 0 \
    --oddR 1.2 \
    --pval 0.001


