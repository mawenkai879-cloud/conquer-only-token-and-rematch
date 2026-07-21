#!/bin/bash
# Flickr30K Baseline: Continue training from epoch 60 to epoch 80
root_dir=/mnt/mawk/CONQUER-main/data
tau=0.015 
margin=0.1
ccl_weight=0.5  # Full model: CCL enabled
rematch_weight=0.5  # Full model: Rematch enabled
select_ratio=0.3
loss=TAL
DATASET_NAME=Flickr30k

# Path to the checkpoint
CHECKPOINT_DIR=/mnt/mawk/CONQUER-main/run_logs_flickr30k_ablation/Flickr30k/20260323_133948_CONQUER_Flickr30k_Baseline_Full_TAL+sr0.3_tau0.015_margin0.1

CUDA_VISIBLE_DEVICES=0,1,2,3 \
    /root/.conda/envs/peca-clip-official/bin/torchrun \
    --nproc_per_node=4 \
    --master_port=29500 \
    train.py \
    --name CONQUER_Flickr30k_Baseline_Full_Continue \
    --img_aug \
    --txt_aug \
    --batch_size 256 \
    --select_ratio $select_ratio \
    --tau $tau \
    --root_dir $root_dir \
    --output_dir run_logs_flickr30k_ablation \
    --margin $margin \
    --dataset_name $DATASET_NAME \
    --loss_names ${loss}+sr${select_ratio}_tau${tau}_margin${margin} \
    --num_epoch 80 \
    --ccl_weight $ccl_weight \
    --rematch_weight $rematch_weight \
    --resume \
    --resume_ckpt_file $CHECKPOINT_DIR/last.pth
