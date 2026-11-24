# I am doing this in 
# /scratch/zt1/project/cmsc828/user/caspar/torch-setup
cd $SCRATCH            # or /scratch/$USER, check your site docs
module avail          # find compiler/CUDA/cmake modules
module load gcc/11.3.0 cuda/12.3.0 cudnn/8.9.7.29-12
module load cmake/3.26.3 python/3.10.10   # names vary by site

python -m venv $SCRATCH/envs/torchbuild   # or conda create -p ...
source $SCRATCH/envs/torchbuild/bin/activate

git clone --recursive https://github.com/pytorch/pytorch
cd pytorch
git checkout v2.5.0                        # pin a release tag
# Actually, zaratan already has 2.0.1 available, so unsure that 2.5 will work
git submodule sync && git submodule update --init --recursive
pip install -r requirements.txt
# pip install mkl-static mkl-include         # optional, for MKL
