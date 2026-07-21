# CONQUER Flickr30K Token Selection + Rematch

## Final model

This repository packages the final Flickr30K model using token selection and Rematch without CCL.

| Setting | Value |
|---|---:|
| Dataset | Flickr30K |
| Backbone | CLIP ViT-B/16 |
| Token selection ratio | 0.3 |
| Rematch weight | 0.5 |
| CCL weight | 0.0 |
| Batch size | 256 |
| Best epoch | 47 |

## Results

| Direction | R@1 | R@5 | R@10 |
|---|---:|---:|---:|
| Text-to-Image | 76.82 | 93.93 | 96.65 |
| Image-to-Text | 88.95 | 98.42 | 99.31 |

## Checkpoint

The 1,068,268,390-byte checkpoint is stored as parts smaller than GitHub's 100 MB per-file limit.

Reassemble and verify it with:

```bash
bash scripts/assemble_checkpoint.sh
```

Output:

```text
checkpoints/flickr30k_token_rematch/best.pth
```

SHA-256:

```text
ff32c406e0cb6e632a9e9e98b2a069ae645055e8fd83ceeef7802ac75e87ee33
```

The directory also contains the exact training configuration and complete training log.

## Training

Update the dataset and pretrained CLIP paths in `run_flickr30k_token_rematch.sh`, then run:

```bash
bash run_flickr30k_token_rematch.sh
```

The final configuration enables image and text augmentation, sets `select_ratio=0.3`, `rematch_weight=0.5`, and disables CCL with `ccl_weight=0.0`.
