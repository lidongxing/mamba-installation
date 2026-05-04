# 1. 退出环境，重建干净环境
conda deactivate
conda remove -n mamba --all -y
conda create -n mamba python=3.10 -y
conda activate mamba

# 2. 安装 CentOS7 兼容的 CUDA 11.8 + 老版稳定 torch（不挑系统！）
pip install torch==2.0.1+cu118 torchvision==0.15.2+cu118 torchaudio==2.0.2 --index-url https://download.pytorch.org/whl/cu118

# 3. 安装预编译 wheel（跳过编译！！！）
# 重点：直接装预编译包，绝对不编译、不报错
pip install https://github.com/Dao-AILab/causal-conv1d/releases/download/v1.4.0/causal_conv1d-1.4.0+cu118torch2.0cxx11abiFALSE-cp310-cp310-linux_x86_64.whl

pip install https://github.com/state-spaces/mamba/releases/download/v2.2.2/mamba_ssm-2.2.2+cu118torch2.0cxx11abiFALSE-cp310-cp310-linux_x86_64.whl

# 4. 最终验证
python -c "import mamba_ssm; print('✅ mamba-ssm 安装成功！')"
