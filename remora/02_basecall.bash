#!/bin/bash
# Laura Dean
# 22/12/26

# script to SUP basecall ONT pod5 files

#SBATCH --partition=ampereq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=40
#SBATCH --gres=gpu:A100-full:1
#SBATCH --mem=256g
#SBATCH --time=160:00:00
#SBATCH --job-name=basecall
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out


# setup env
module load cuda-12.2.2
DORADO=/gpfs01/home/mbzlld/software_bin/dorado-2.2.0-linux-x64/bin/dorado
POD5S=/gpfs01/home/mbzlld/data/bryant/Maria_1/no_sample_id/20260910_1040_MN49575_FBG32073_6f260b95/pod5

OUTDIR=/gpfs01/home/mbzlld/data/bryant/Maria_1/remora/basecalls
mkdir -p $OUTDIR; cd $OUTDIR

# print job information
echo
echo "Dorado basecalling job"
echo "======================"
echo
echo "Job ID:              ${SLURM_JOB_ID:-not-running-under-slurm}"
echo "Job name:            ${SLURM_JOB_NAME:-unknown}"
echo "Compute node:        $(hostname)"
echo "Start time:          $(date)"
echo
echo "Dorado executable:   $DORADO"
echo "Dorado version:      $("$DORADO" --version 2>&1 | head -n 1)"
echo "Output directory:    $OUTDIR"
echo "Pod5 files:          $POD5S"
echo
echo "CPU threads:         $SLURM_CPUS_PER_TASK"
echo "CUDA_VISIBLE_DEVICES:${CUDA_VISIBLE_DEVICES:-not-set}"
echo

if command -v nvidia-smi >/dev/null 2>&1; then
    echo "Allocated GPU information:"
    nvidia-smi \
        --query-gpu=index,name,memory.total,driver_version \
        --format=csv,noheader
    echo
fi

# SUP basecall the reads
$DORADO basecaller \
	--recursive \
        --emit-moves \
	--no-trim \
	--kit-name SQK-RBK114-24 \
	--models-directory /gpfs01/home/mbzlld/data/dorado_models/dorado_models \
	sup@latest \
       	$POD5S > SUP_basecalls.bam


# unload module
module unload cuda-12.2.2
