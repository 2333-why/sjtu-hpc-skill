#!/bin/sh
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --time=00:02:00
#SBATCH --output=slurm-%j.out
#SBATCH --error=slurm-%j.err
set -eu
umask 077
printf 'Slurm job %s completed the text example.\n' "${SLURM_JOB_ID:?}" > result.txt
