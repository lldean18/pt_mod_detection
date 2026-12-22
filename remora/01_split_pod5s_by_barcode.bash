#!/bin/bash
# Laura Dean
# 22/12/26

# script to split pod5s by barcode

#SBATCH --job-name=pod5_split
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=20g
#SBATCH --time=3:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out

source $HOME/.bash_profile
cd /gpfs01/home/mbzlld/data/bryant/Maria_1/no_sample_id
mkdir -p pod5_by_barcode read_ids

for file in ~/data/bryant/Maria_1/basecalls/demultiplexed/bam_pass/barcode*/*_0.bam; do
    name=$(basename "$file" .bam)

    conda activate samtools1.24
    samtools view "$file" | cut -f1 > "read_ids/$name.txt"
    conda deactivate

    conda activate pod5
    pod5 filter \
      --recursive \
      --ids "read_ids/$name.txt" \
      --output "pod5_by_barcode/$name.pod5" \
    /gpfs01/home/mbzlld/data/bryant/Maria_1/no_sample_id/20260910_1040_MN49575_FBG32073_6f260b95/pod5 \
    conda deactivate
done
