# Flickr30K Ablation Study

## 基准配置（已有最佳结果）
- **t2i R@1**: 75.66%
- **i2t R@1**: 89.25%
- **配置**: TAL + CCL(0.5) + Rematch(0.5) + TokenSel(0.3) + ImgAug + TxtAug

## 消融实验列表

| 实验名称 | 脚本 | 移除模块 | 预期影响 |
|---------|------|---------|---------|
| **Baseline** | `run_ablation_baseline.sh` | 无（完整模型） | 作为对比基准 |
| **w/o CCL** | `run_ablation_wo_ccl.sh` | CCL (对比一致性损失) | 测试跨粒度一致性的作用 |
| **w/o Rematch** | `run_ablation_wo_rematch.sh` | L2RM (样本重匹配) | 测试样本加权的贡献 |
| **w/o CCL & Rematch** | `run_ablation_wo_ccl_rematch.sh` | CCL + Rematch | 只保留基础TAL损失 |
| **w/o Token Selection** | `run_ablation_wo_tokensel.sh` | Token选择机制 | 使用全部token vs 选择性token |
| **w/o Image Aug** | `run_ablation_wo_imgaug.sh` | 图像增强 | 测试数据增强的影响 |

## 运行方式

```bash
# 进入目录
cd /mnt/mawk/CONQUER-main

# 给脚本添加执行权限
chmod +x ablation_f30k/*.sh

# 运行单个实验（示例）
bash ablation_f30k/run_ablation_wo_ccl.sh

# 或者按顺序运行所有实验
for script in ablation_f30k/run_ablation_*.sh; do
    echo "Running $script..."
    bash $script
    echo "Finished $script"
    echo "---"
done
```

## 结果收集

所有消融实验结果会保存在：
- `/mnt/mawk/CONQUER-main/run_logs_flickr30k_ablation/`

每个实验的最佳R@1会记录在对应的 `train_log.txt` 中。

## 关键参数对比

| 实验 | ccl_weight | rematch_weight | select_ratio | img_aug |
|-----|-----------|---------------|-------------|---------|
| Baseline | 0.5 | 0.5 | 0.3 | ✓ |
| w/o CCL | **0.0** | 0.5 | 0.3 | ✓ |
| w/o Rematch | 0.5 | **0.0** | 0.3 | ✓ |
| w/o CCL & Rematch | **0.0** | **0.0** | 0.3 | ✓ |
| w/o Token Selection | 0.5 | 0.5 | **1.0** | ✓ |
| w/o Image Aug | 0.5 | 0.5 | 0.3 | **✗** |
