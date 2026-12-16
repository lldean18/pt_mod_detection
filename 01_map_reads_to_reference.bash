#!/bin/bash
# Laura Dean
# 16/12/26

# script to map ONT long reads to a reference genome

#SBATCH --job-name=PT_map_ONT
#SBATCH --partition=hmemq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=34
#SBATCH --mem=40g
#SBATCH --time=12:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out
#SBATCH --array=1-2

# setup env
source $HOME/.bash_profile
conda activate minimap2

OUTDIR=/gpfs01/home/mbzlld/data/bryant/Maria_1/bams
mkdir -p $OUTDIR
cd $OUTDIR

# Photorhabdus khanii is barcode 03 and 15
# the first barcode is the PCR sample

SAMPLE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ~/code_and_scripts/config_files/Maria_barcodes_for_mapping.txt)
REFERENCE=~/data/bryant/photorhabdus_assembly/polypolish/323630L_Photorhabduskhanii_polished.fna
READS=~/data/bryant/Maria_1/basecalls/demultiplexed/bam_pass/${SAMPLE}/FBG32073_pass_${SAMPLE}_6f260b95_00000000_0_trimmed.fastq.gz

# map the reads to the reference
minimap2 \
    -ax map-ont \
    -t $SLURM_CPUS_PER_TASK \
    $REFERENCE $READS > ${SAMPLE}_map_$(basename ${REFERENCE%.*}).sam 

# sort the sam file and convert to bam format
samtools sort \
    --threads $SLURM_CPUS_PER_TASK \
    --output-fmt BAM \
    -o ${SAMPLE}_map_$(basename ${REFERENCE%.*}).bam ${SAMPLE}_map_$(basename ${REFERENCE%.*}).sam

# index the bam
samtools index \
--threads $SLURM_CPUS_PER_TASK \
${SAMPLE}_map_$(basename ${REFERENCE%.*}).bam

# remove sam file
rm ${SAMPLE}_map_$(basename ${REFERENCE%.*}).sam

conda deactivate

