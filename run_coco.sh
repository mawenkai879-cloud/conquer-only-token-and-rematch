#!/bin/bash
root_dir=/mnt/mawk/PECA-CLIP-main/datasets/coco_zipcheck/coco-images
tau=0.015
margin=0.1
ccl_weight=0.5
rematch_weight=0.5
select_ratio=0.3
loss=TAL
DATASET_NAME=COCO

CUDA_VISIBLE_DEVICES=0,1,2,3 \
    /root/.conda/envs/peca-clip-official/bin/torchrun \
    --nproc_per_node=4 \
    --master_port=29502 \
    train.py \
    --name CONQUER_COCO \
    --img_aug \
    --txt_aug \
    --batch_size 128 \
    --select_ratio $select_ratio \
    --tau $tau \
    --root_dir $root_dir \
    --output_dir run_logs_coco \
    --margin $margin \
    --dataset_name $DATASET_NAME \
    --coco_eval_mode 5k \
    --loss_names ${loss}+sr${select_ratio}_tau${tau}_margin${margin} \
    --num_epoch 60 \
    --ccl_weight $ccl_weight \
    --num_workers 2 \
    --rematch_weight $rematch_weight
