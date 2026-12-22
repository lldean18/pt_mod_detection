#!/bin/bash
# Laura Dean
# 17/12/26


# move to place to install virtual env first

# setup env
module load pytorch-uoneasy/2.1.2-foss-2023a-CUDA-12.1.1
#python3 -m venv ~/software_bin/python_venvs/remora
source ~/software_bin/python_venvs/remora/bin/activate
#pip install ont-remora

OUTDIR=/gpfs01/home/mbzlld/data/bryant/Maria_1/remora
mkdir -p $OUTDIR; cd $OUTDIR



remora \
  dataset prepare \
  can_reads.pod5 \
  can_mappings.bam \
  --output-path can_chunks \
  --refine-kmer-level-table levels.txt \
  --refine-rough-rescale \
  --motif CG 0 \
  --mod-base-control

remora \
  dataset prepare \
  mod_reads.pod5 \
  mod_mappings.bam \
  --output-path mod_chunks \
  --refine-kmer-level-table levels.txt \
  --refine-rough-rescale \
  --motif CG 0 \
  --mod-base m 5mC



deactivate

