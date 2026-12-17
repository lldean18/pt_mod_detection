#!/bin/bash
# Laura Dean
# 17/12/26


#move to place to install virtual env first

# setup env
module load pytorch-uoneasy/2.1.2-foss-2023a-CUDA-12.1.1
python3 -m venv remora
source remora/bin/activate
pip install ont-remora



deactivate

