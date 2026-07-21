#!/bin/bash
# 枸杞害虫数据集: CONQUER CARE (Token Selection) + CS散度
# 配置说明：
# - 关闭PECA多裁剪增强 (不使用--use-imagecrop-aug)
# - 使用Token Selection (CARE模块)
# - 使用CS散度 (cs_weight=0.2)
# - 关闭CCL (ccl_weight=0)
# - 使用蒸馏 (momentum_teacher=0.9995)

set -e
export PYTORCH_ALLOC_CONF=expandable_segments:True
export CUDA_VISIBLE_DEVICES=0,1,2,3

cd /mnt/mawk/PECA-CLIP-main/src

echo "=========================================="
echo "枸杞害虫数据集训练"
echo "配置: CONQUER CARE + CS散度"
echo "=========================================="
echo "  - PECA多裁剪: 关闭"
echo "  - CARE模块 (部分，PECA项目限制): 开启"
echo "    * Token Selection: 开启"
echo "    * CCL (一致性损失): 开启 (weight=0.5)"
echo "    * Rematch: ❌ 不可用 (PECA项目未实现)"
echo "  - CS散度: 开启 (weight=0.2, sigma=1.0)"
echo "  - 蒸馏: 开启 (momentum=0.9995)"
echo ""
echo "注: 完整CARE需要Rematch，但PECA项目未实现该模块"
echo "=========================================="

TRAIN_DATA='../datasets/img_dataset/train/train-{00000..00007}.tar'
VAL_DATA='../datasets/img_dataset/val/val-00000.tar'

/root/.conda/envs/peca-clip-official/bin/torchrun \
    --nproc_per_node=4 \
    --master_port=29516 \
    -m main \
    --model ViT-B-16 \
    --pretrained ../cosmos_vitb16_merged30m.pt \
    --use-adapter \
    --cosmos \
    --attentional-pool \
    --output-all \
    --caption-sampling-mode multi_captions \
    --num-sampled-captions 4 \
    --train-data "$TRAIN_DATA" \
    --train-num-samples 7596 \
    --val-data "$VAL_DATA" \
    --val-num-samples 949 \
    --dataset-type webdataset \
    --batch-size 32 \
    --epochs 50 \
    --lr 5e-4 \
    --warmup 500 \
    --wd 0.1 \
    --precision amp \
    --momentum-teacher 0.9995 \
    --ccl-weight 0.5 \
    --cs-weight 0.2 \
    --cs-sigma 1.0 \
    --workers 2 \
    --log-every-n-steps 10 \
    --logs-dir ../logs/goji_care_cs \
    --name goji_care_cs_$(date +%Y%m%d_%H%M%S) \
    --save-frequency 10 \
    --seed 2024
