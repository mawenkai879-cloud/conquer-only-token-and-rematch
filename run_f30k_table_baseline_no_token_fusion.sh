#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

root_dir=/mnt/mawk/CONQUER-main/data
pretrain_choice=/mnt/mawk/CONQUER-main/ablation_coco/pretrained/ViT-B-16.pt
tau=0.015
margin=0.1
ccl_weight=0.0
rematch_weight=0.0
fusion_weight=0.5
select_ratio=1.0
cs_sigma=1.0
loss=TAL
DATASET_NAME=Flickr30k
EXP_NAME=CONQUER_F30K_Table_Baseline_NoToken_Fusion
OUTPUT_DIR=run_logs_flickr30k_table_batch

CUDA_VISIBLE_DEVICES=0,1,2,3 \
    /root/.conda/envs/peca-clip-official/bin/torchrun \
    --nproc_per_node=4 \
    --master_port=29532 \
    train.py \
    --name $EXP_NAME \
    --pretrain_choice $pretrain_choice \
    --img_aug \
    --txt_aug \
    --batch_size 256 \
    --select_ratio $select_ratio \
    --tau $tau \
    --root_dir $root_dir \
    --output_dir $OUTPUT_DIR \
    --margin $margin \
    --dataset_name $DATASET_NAME \
    --loss_names ${loss}+TableBaselineNoTokenFusion_tau${tau}_margin${margin}_sigma${cs_sigma} \
    --num_epoch 60 \
    --num_workers 8 \
    --ccl_weight $ccl_weight \
    --rematch_weight $rematch_weight \
    --fusion_weight $fusion_weight \
    --cs_sigma $cs_sigma \
    --use_rematch_cs_fusion
