# Flickr30K 消融实验 - 3个核心实验

## 基准结果（已有）
- **t2i R@1**: 75.66%
- **i2t R@1**: 89.25%
- **完整配置**: TAL + CCL(0.5) + Rematch(0.5) + TokenSel(0.3)

## 消融实验列表

| # | 实验名称 | 脚本 | 修改参数 | 测试目的 |
|---|---------|------|---------|---------|
| 1 | **w/o CCL** | `run_ablation_wo_ccl.sh` | `--ccl_weight 0.0` | 测试对比一致性损失的贡献 |
| 2 | **w/o Rematch** | `run_ablation_wo_rematch.sh` | `--rematch_weight 0.0` | 测试样本重匹配模块的作用 |
| 3 | **w/o CCL & Rematch** | `run_ablation_wo_ccl_rematch.sh` | `--ccl_weight 0.0 --rematch_weight 0.0` | 只保留基础TAL损失 |

## 快速启动

### 方式1：批量运行所有3个实验（推荐）

```bash
cd /mnt/mawk/CONQUER-main
chmod +x ablation_f30k/run_all_ablations.sh
nohup bash ablation_f30k/run_all_ablations.sh > ablation_f30k/nohup.log 2>&1 &
```

### 方式2：单独运行某个实验

```bash
cd /mnt/mawk/CONQUER-main
chmod +x ablation_f30k/*.sh

# 运行单个实验
bash ablation_f30k/run_ablation_wo_ccl.sh
# 或
bash ablation_f30k/run_ablation_wo_rematch.sh
# 或
bash ablation_f30k/run_ablation_wo_ccl_rematch.sh
```

## 结果位置

所有实验结果保存在：
```
/mnt/mawk/CONQUER-main/run_logs_flickr30k_ablation/
├── Flickr30k/
│   ├── <timestamp>_CONQUER_Flickr30k_wo_CCL_TAL+...
│   ├── <timestamp>_CONQUER_Flickr30k_wo_Rematch_TAL+...
│   └── <timestamp>_CONQUER_Flickr30k_wo_CCL_Rematch_TAL+...
```

每个目录下的 `train_log.txt` 包含完整训练日志和最佳R@1指标。

## 预期运行时间

每个实验约需：**6-8小时**（60 epochs）
总计：**18-24小时**

## 监控进度

```bash
# 查看批量运行日志
tail -f /mnt/mawk/CONQUER-main/ablation_f30k/batch_run.log

# 查看某个实验的实时日志
tail -f /mnt/mawk/CONQUER-main/run_logs_flickr30k_ablation/Flickr30k/<实验目录>/train_log.txt

# 检查进程
ps aux | grep train.py
```

## 参数对比表

| 实验 | ccl_weight | rematch_weight | 其他参数 |
|-----|-----------|---------------|---------|
| **Baseline** (已有) | 0.5 | 0.5 | select_ratio=0.3, img_aug=True |
| **w/o CCL** | **0.0** | 0.5 | select_ratio=0.3, img_aug=True |
| **w/o Rematch** | 0.5 | **0.0** | select_ratio=0.3, img_aug=True |
| **w/o CCL & Rematch** | **0.0** | **0.0** | select_ratio=0.3, img_aug=True |
