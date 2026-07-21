#!/bin/bash
# 枸杞害虫数据集: CONQUER (CARE) + CS散度
# 不使用PECA，只使用CONQUER的CARE模块 + CS散度

root_dir=/mnt/mawk/CONQUER-main/data
tau=0.015 
margin=0.1
ccl_weight=0.0      # 不使用CCL
rematch_weight=0.0  # 不使用Rematch
cs_weight=0.2       # 使用CS散度，权重0.2
cs_sigma=1.0        # CS散度的sigma参数
select_ratio=0.3    # Token selection ratio (CARE)
loss=TAL
DATASET_NAME=goji_pest  # 枸杞害虫数据集

echo "=========================================="
echo "枸杞害虫数据集训练"
echo "配置: CONQUER (CARE) + CS散度"
echo "=========================================="
echo "  - CCL: 关闭 (ccl_weight=0.0)"
echo "  - Rematch: 关闭 (rematch_weight=0.0)"
echo "  - CS散度: 开启 (cs_weight=0.2, sigma=1.0)"
echo "  - Token Selection (CARE): 开启 (ratio=0.3)"
echo "=========================================="

CUDA_VISIBLE_DEVICES=0,1,2,3 \
    /root/.conda/envs/peca-clip-official/bin/torchrun \
    --nproc_per_node=4 \
    --master_port=29501 \
    train.py \
    --name CONQUER_CARE_CS_Goji \
    --img_aug \
    --txt_aug \
    --batch_size 256 \
    --select_ratio $select_ratio \
    --tau $tau \
    --root_dir $root_dir \
    --output_dir run_logs_goji \
    --margin $margin \
    --dataset_name $DATASET_NAME \
    --loss_names ${loss}+sr${select_ratio}_tau${tau}_margin${margin} \
    --num_epoch 60 \
    --ccl_weight $ccl_weight \
    --rematch_weight $rematch_weight \
    --cs_weight $cs_weight \
    --cs_sigma $cs_sigma
