# CONQUER 在 Flickr30k 上的训练记录

## 1. 任务概述

- **数据集**：`Flickr30k`
- **项目代码**：`/mnt/mawk/CONQUER-main`
- **训练日志**：`/mnt/mawk/CONQUER-main/train_flickr30k.log`
- **主训练入口**：`/mnt/mawk/CONQUER-main/train.py`
- **核心训练循环**：`/mnt/mawk/CONQUER-main/processor/processor.py`
- **评估输出**：`/mnt/mawk/CONQUER-main/utils/metrics.py`

## 2. 本次训练的关键信息

本次运行是在 `Flickr30k` 数据集上训练 `CONQUER` 模型，过程中包含 `main_loss`、`loss_ccl` 和 `loss_rematch` 等损失项，并在每个 epoch 结束后执行双向图文检索评估。

训练后期出现了数值不稳定现象：从较后面的 epoch 开始，日志中出现 `main_loss: nan`、`loss_ccl: nan`、`loss_rematch: nan`。因此后续评估结果不再可信。

## 3. 最佳指标记录

这里统一以 **`t2i R@1` 最高** 作为最佳结果标准。

### 3.1 t2i R@1 最高的轮次

根据 `train_flickr30k.log`，`CONQUER-t2i` 的最高 `R@1` 出现在：

- **Epoch 13**
- **t2i R@1 = 75.36**

这也与训练日志末尾记录的：

- `best R1: 75.3648910522461 at epoch 13`

一致，说明代码内部保存 `best checkpoint` 时采用的就是 **t2i R@1**。

### 3.2 当时的完整指标

#### CONQUER-t2i
- `R@1`: **75.36**
- `R@5`: **93.75**
- `R@10`: **96.61**
- `mAP`: **83.22**
- `mINP`: **83.22**
- `rSum`: **265.7199**

#### i2t
- `R@1`: **88.17**
- `R@5`: **98.32**
- `R@10`: **99.41**
- `mAP`: **77.97**
- `mINP`: **56.63**
- `rSum`: **285.89743**

## 4. 训练后期异常与“崩溃”记录

### 4.1 首次出现明显异常的轮次

从日志看，训练在后期开始出现严重数值不稳定：

- **Epoch 57** 开始已经明确出现：
  - `main_loss: nan`
  - `loss_ccl: nan`
  - `loss_rematch: nan`

也就是说，**第一次明确出现训练崩溃征兆的轮次是 epoch 57**。

### 4.2 异常表现

在 `epoch 57` 及之后的 `epoch 58 / 59 / 60` 中，日志持续出现类似内容：

```text
Epoch[57] Iteration[100/566], main_loss: nan, loss_ccl: nan, loss_rematch: nan
```

这说明虽然程序没有立刻中断退出，但训练目标已经数值发散，后续 epoch 的结果不能作为有效性能依据。

### 4.3 结论

因此如果要写“崩溃轮次”，建议记录为：

- **训练首次数值崩溃/发散：Epoch 57**

而不是简单写程序在某一步直接退出，因为这次更准确的情况是：

- **训练后期数值发散**
- **但进程并未在第一次异常时立即硬退出**
- **后续 epoch 仍继续运行，但结果已失真**

## 5. 已做过的相关修复

在这次 `Flickr30k + CONQUER` 调试过程中，已经做过以下修复：

- 修复了 `DDP` 下 `get_loss()` 中 GMM 输入未正确聚合的问题。
- 修复了 `i2t` 指标打印时 `PrettyTable` 列数不匹配的问题。
- 修复了 GMM 归一化中可能出现的除零与 `NaN` 问题。
- 在训练循环中加入了 `Non-finite loss` 检测逻辑，用于识别 `NaN/Inf`。
- 修改测试逻辑，只评估 `best.pth`，避免 `last.pth` 在数值发散后误导结果。

## 6. 建议引用方式

如果你后续要在论文、实验记录或汇报里引用这次训练结果，建议这样写：

- `CONQUER` 在 `Flickr30k` 上训练时，**最佳 t2i R@1** 出现在 `epoch 13`，对应 `t2i R@1 = 75.36`。
- 该轮同时对应日志中保存的 `best R1 = 75.3649`。
- 训练在 **epoch 57** 开始出现明显数值发散，后续 `epoch 57-60` 的结果不再可信。

## 7. 相关文件

- 日志文件：`/mnt/mawk/CONQUER-main/train_flickr30k.log`
- 训练入口：`/mnt/mawk/CONQUER-main/train.py`
- 训练循环：`/mnt/mawk/CONQUER-main/processor/processor.py`
- 指标输出：`/mnt/mawk/CONQUER-main/utils/metrics.py`
