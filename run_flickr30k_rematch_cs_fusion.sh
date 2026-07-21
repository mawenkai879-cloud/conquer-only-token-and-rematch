#!/bin/bash
# Flickr30K: Rematch + CS Divergence Fusion
# This script tests the fusion of Rematch and CS divergence on hard samples

root_dir=/mnt/mawk/CONQUER-main/data
tau=0.015 
margin=0.1
ccl_weight=0.5
rematch_weight=0.5
select_ratio=0.3
cs_sigma=1.0
loss=TAL
DATASET_NAME=Flickr30k

echo "=========================================="
echo "Flickr30K: Rematch + CS Fusion Training"
echo "=========================================="
echo "Configuration:"
echo "  - CCL weight: $ccl_weight"
echo "  - Rematch weight: $rematch_weight"
echo "  - Token Selection ratio: $select_ratio"
echo "  - CS sigma: $cs_sigma"
echo "  - Fusion: ENABLED (CS on hard samples)"
echo "=========================================="

CUDA_VISIBLE_DEVICES=0,1,2,3 \
    /root/.conda/envs/peca-clip-official/bin/torchrun \
    --nproc_per_node=4 \
    --master_port=29501 \
    train.py \
    --name CONQUER_Flickr30k_Rematch_CS_Fusion \
    --img_aug \
    --txt_aug \
    --batch_size 256 \
    --select_ratio $select_ratio \
    --tau $tau \
    --root_dir $root_dir \
    --output_dir run_logs_flickr30k_fusion \
    --margin $margin \
    --dataset_name $DATASET_NAME \
    --loss_names ${loss}+RematchCS_sr${select_ratio}_tau${tau}_margin${margin}_sigma${cs_sigma} \
    --num_epoch 60 \
    --ccl_weight $ccl_weight \
    --rematch_weight $rematch_weight \
    --cs_sigma $cs_sigma \
    --use_rematch_cs_fusion
