#!/bin/bash
# Laura Dean
# 16/12/26

# script to detect pt modifications with the ELIGOS tool

#SBATCH --job-name=eligos
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=30g
#SBATCH --time=20:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out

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
REGIONS=~/data/bryant/photorhabdus_assembly/polypolish/annotation/323630L_Photorhabduskhanii_polished.bed
TEST=barcode15
CONTROL=barcode03

# hashing out this section because I ran it already. This took: time = 03:14:41, MAXRSS = 17.65G with CPU = 32
##  ## Index reference sequence
##  samtools faidx $REFERENCE
##  
##  # Run ELIGOS to compare between samples
##  singularity exec /gpfs01/home/mbzlld/software_bin/singularity/eligos2.sif eligos2 pair_diff_mod \
##      -tbam /gpfs01/home/mbzlld/data/bryant/Maria_1/bams/${TEST}_map_$(basename ${REFERENCE%.*}).bam \
##      -cbam /gpfs01/home/mbzlld/data/bryant/Maria_1/bams/${CONTROL}_map_$(basename ${REFERENCE%.*}).bam \
##      -reg $REGIONS \
##      -ref $REFERENCE \
##      -t $SLURM_CPUS_PER_TASK \
##      --pval 0.001 \
##      --oddR 1.2 \
##      --esb 0 \
##      --prefix $(basename ${REFERENCE%.*}) \
##      -o $(basename ${REFERENCE%.*})

# Extract potential base A modified using eligos2 filter and filter out homopolymer sequence
singularity exec /gpfs01/home/mbzlld/software_bin/singularity/eligos2.sif eligos2 filter \
    -i $(basename ${REFERENCE%.*})/${TEST}_map_$(basename ${REFERENCE%.*})_vs_${CONTROL}_map_$(basename ${REFERENCE%.*})_on_$(basename ${REFERENCE%.*})_baseExt0.txt \
    --homopolymer \
    --esb 0 \
    --oddR 1.2 \
    --pval 0.001


#    -i ${TEST}_map_$(basename ${REFERENCE%.*})_vs_${CONTROL}_map_$(basename ${REFERENCE%.*})_on_$(basename ${REFERENCE%.*})_baseExt0.txt \
