# CONQUER: Token Selection + Rematch

This repository contains the final Flickr30K image-text retrieval model using Token Selection and Rematch without CCL.

Final test performance:

| Direction | R@1 | R@5 | R@10 |
|---|---:|---:|---:|
| Text-to-Image | 76.82 | 93.93 | 96.65 |
| Image-to-Text | 88.95 | 98.42 | 99.31 |

The trained checkpoint, exact configuration, training log, source code, and reproduction script are included. See [`MODEL_CARD.md`](MODEL_CARD.md) for full details.

After cloning, reconstruct and verify the checkpoint:

```bash
bash scripts/assemble_checkpoint.sh
```

The verified model is written to `checkpoints/flickr30k_token_rematch/best.pth`.

## What is included in this branch

- Base CONQUER training pipeline
- CS divergence training support
- Independent fusion loss control via `--fusion_weight`
- F30K ablation scripts for the four table experiments
- Additional helper launch scripts for standalone CS and fusion runs

## Key files

- `processor/processor.py`
  - training loss assembly
  - independent `fusion_weight` support
  - detailed logging for `loss_fusion`, `loss_cs_hard`, and `loss_kl_hard`
- `utils/options.py`
  - argument parser definitions
  - includes `--fusion_weight`, `--cs_weight`, `--cs_sigma`, and `--use_rematch_cs_fusion`
- `run_f30k_table_baseline_no_token_no_fusion.sh`
- `run_f30k_table_baseline_no_token_fusion.sh`
- `run_f30k_table_token_only.sh`
- `run_f30k_table_token_fusion.sh`
- `run_f30k_original_cs_rematch_token.sh`
- `run_f30k_cs_rematch_token.sh`

## Environment

This branch was run in a Python 3.10 environment with PyTorch and CUDA.

Install dependencies with:

```bash
pip install -r requirements.txt
```

If your environment does not already include PyTorch, install a CUDA-compatible PyTorch build separately first, then install the rest of the requirements.

## Pretrained CLIP weight

This project expects a ViT-B/16 CLIP weight.

Recommended local path used by the provided scripts:

```bash
/mnt/mawk/CONQUER-main/ablation_coco/pretrained/ViT-B-16.pt
```

If you change the location, update the `pretrain_choice` variable in the shell scripts accordingly.

## Dataset preparation

The Flickr30K scripts in this branch use:

```bash
root_dir=/mnt/mawk/CONQUER-main/data
dataset_name=Flickr30k
```

Make sure your Flickr30K data and annotations are prepared under that root, or modify the scripts to match your local layout.

## Independent fusion loss behavior

This branch introduces:

```bash
--fusion_weight
```

Behavior:

- `rematch_weight` controls only the original rematch loss
- `fusion_weight` controls only the Rematch+CS fusion loss
- `cs_weight` controls only the original standalone CS loss

This means you can run:

- rematch only
- fusion only
- standalone CS only
- token selection only

without coupling fusion to rematch.

## Main F30K table scripts

The following four scripts correspond to the final Flickr30K ablation table used in this branch.

### 1. No token, no fusion

```bash
bash run_f30k_table_baseline_no_token_no_fusion.sh
```

Settings:

- `select_ratio=1.0`
- `ccl_weight=0.0`
- `rematch_weight=0.0`
- `fusion_weight=0.0`

### 2. No token, fusion

```bash
bash run_f30k_table_baseline_no_token_fusion.sh
```

Settings:

- `select_ratio=1.0`
- `ccl_weight=0.0`
- `rematch_weight=0.0`
- `fusion_weight=0.5`
- `use_rematch_cs_fusion`

### 3. Token only

```bash
bash run_f30k_table_token_only.sh
```

Settings:

- `select_ratio=0.3`
- `ccl_weight=0.0`
- `rematch_weight=0.0`
- `fusion_weight=0.0`

### 4. Token and fusion

```bash
bash run_f30k_table_token_fusion.sh
```

Settings:

- `select_ratio=0.3`
- `ccl_weight=0.0`
- `rematch_weight=0.0`
- `fusion_weight=0.5`
- `use_rematch_cs_fusion`

## Batch launch

To run the four table experiments sequentially:

```bash
bash run_f30k_table_batch.sh
```

Logs are written to:

- `table_batch_logs/`

Training outputs are written to:

- `run_logs_flickr30k_table_batch/`

## Additional scripts

### Fusion run with token selection

```bash
bash run_f30k_cs_rematch_token.sh
```

### Original standalone CS + rematch + token selection

```bash
bash run_f30k_original_cs_rematch_token.sh
```

## Best F30K ablation results in this branch

Using the checkpoint with the highest `t2i R1` for each script:

| Experiment | t2i R1 | t2i R5 | t2i R10 | t2i mAP | i2t R1 |
|---|---:|---:|---:|---:|---:|
| no token + no fusion | 75.07 | 93.27 | 96.53 | 83.15 | 89.15 |
| no token + fusion | 75.23 | 93.29 | 96.53 | 83.21 | 87.87 |
| token only | 76.06 | 93.75 | 96.73 | 83.87 | 88.36 |
| token + fusion | 76.27 | 93.39 | 96.37 | 83.77 | 88.17 |

## Notes for GitHub distribution

- Generated logs are excluded by `.gitignore`
- Training output directories are excluded by `.gitignore`
- Dataset files are excluded by `.gitignore`
- Pretrained weights are excluded by `.gitignore`

After cloning the repository, the expected workflow is:

```bash
git clone <your-repo-url>
cd CONQUER-main
pip install -r requirements.txt
bash run_f30k_table_token_only.sh
```

Adjust paths in the shell scripts if your local machine does not use `/mnt/mawk/CONQUER-main`.

## Citation

If you use this codebase, please cite the original CONQUER work.
