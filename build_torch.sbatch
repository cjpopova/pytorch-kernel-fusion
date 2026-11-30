#!/bin/bash
#SBATCH --job-name=build-torch
#SBATCH --partition=gpu            # a partition with the target GPUs
#SBATCH --gpus=a100:1               # lets the build see the GPU/arch (optional)
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=20:00
#SBATCH --output=build_%j.log

module purge
module load hpcc/zaratan
module load gcc/11.3.0 cuda/12.3.0 cudnn/8.9.7.29-12
module load cmake/3.26.3 # instead load cmake below
module load python/3.10.10

source /scratch/zt1/project/cmsc828/user/caspar/torch-setup/envs/torchbuild/bin/activate

unset CMAKE_ROOT
export CMAKE_PREFIX_PATH="$VIRTUAL_ENV"
#pip install cmake ninja
export CMAKE_EXECUTABLE=$(which cmake)
which cmake; cmake --version

cd /scratch/zt1/project/cmsc828/user/caspar/torch-setup/pytorch

export USE_CUDA=1
export TORCH_CUDA_ARCH_LIST="8.0"   # A100=8.0, H100=9.0, V100=7.0, L40/Ada=8.9
export MAX_JOBS=$SLURM_CPUS_PER_TASK
export TMPDIR=/scratch/zt1/project/cmsc828/user/caspar/tmp && mkdir -p $TMPDIR
# optional: export USE_NCCL=1 USE_DISTRIBUTED=1

which cmake; cmake --version
python setup.py develop 
# or: pip install --no-build-isolation -v -e .
