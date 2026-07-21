#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

root_dir=/mnt/mawk/CONQUER-main/data
pretrain_choice=/mnt/mawk/CONQUER-main/ablation_coco/pretrained/ViT-B-16.pt
tau=0.015
margin=0.1
ccl_weight=0.0
rematch_weight=0.5
cs_weight=0.5
select_ratio=0.3
cs_sigma=1.0
loss=TAL
DATASET_NAME=Flickr30k
EXP_NAME=CONQUER_Flickr30k_OriginalCS_Rematch_Token
OUTPUT_DIR=run_logs_flickr30k_original_cs

CUDA_VISIBLE_DEVICES=0,1,2,3 \
    /root/.conda/envs/peca-clip-official/bin/torchrun \
    --nproc_per_node=4 \
    --master_port=29522 \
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
    --loss_names ${loss}+OriginalCSRematchToken_sr${select_ratio}_tau${tau}_margin${margin}_sigma${cs_sigma}_csw${cs_weight} \
    --num_epoch 60 \
    --num_workers 8 \
    --ccl_weight $ccl_weight \
    --rematch_weight $rematch_weight \
    --cs_weight $cs_weight \
    --cs_sigma $cs_sigma
