# PECA + CARE + CS Divergence

This branch contains the integration of CARE (Token Selection + CCL) and CS Divergence into the PECA-CLIP framework for fine-grained image-text retrieval tasks.

## Overview

PECA (Parameter-Efficient Cross-modal Adapter) is a framework for fine-grained vision-language tasks. This implementation extends PECA with:

- **Token Selection**: From CONQUER's CARE module
- **CCL (Contrastive Consistency Loss)**: Global-local consistency constraint
- **CS Divergence**: Cauchy-Schwarz divergence for distribution alignment
- **Teacher-Student Distillation**: Momentum teacher for knowledge transfer

**Note**: PECA does not include the Rematch (L2RM) module from CONQUER.

## Key Files

### Core Implementation
- `peca_cs_alignment_loss.py`: CS Divergence loss implementation (from PECA)
- `peca_run_goji_care_cs.sh`: Training script for Goji pest dataset

### Configuration
The training script uses the following configuration:
```bash
--ccl-weight 0.5          # CCL loss weight
--cs-weight 0.2           # CS divergence weight
--cs-sigma 1.0            # CS kernel sigma
--momentum-teacher 0.9995 # Teacher momentum for distillation
--use-adapter             # Use parameter-efficient adapter
--attentional-pool        # Attentional pooling
--output-all              # Output all tokens (for Token Selection)
```

## Usage

### Training on Goji Pest Dataset

```bash
cd /path/to/PECA-CLIP-main
bash run_goji_care_cs.sh
```

### Key Parameters

- **PECA Multi-crop**: Disabled (not using `--use-imagecrop-aug`)
- **Token Selection**: Enabled via `--output-all` and `--attentional-pool`
- **CCL**: Enabled with weight 0.5
- **CS Divergence**: Enabled with weight 0.2, sigma 1.0
- **Distillation**: Enabled with momentum 0.9995

## Experimental Results

### Goji Pest Dataset (50 epochs)

Training in progress...

## Differences from CONQUER

| Component | CONQUER | PECA |
|-----------|---------|------|
| Token Selection | ✅ | ✅ |
| CCL | ✅ | ✅ |
| Rematch (L2RM) | ✅ | ❌ |
| CS Divergence | ✅ | ✅ |
| Multi-crop Aug | ❌ | ✅ (disabled in this config) |
| Distillation | ❌ | ✅ |

## Citation

If you use this code, please cite both CONQUER and PECA:

```bibtex
@misc{xie2026conquer,
  title={CONQUER: Context-Aware Representation with Query Enhancement for Text-Based Person Search},
  author={Xie, Zequn},
  year={2026}
}
```

## Dataset Format

The Goji pest dataset uses WebDataset format:
- Training: `train-{00000..00007}.tar` (7596 samples)
- Validation: `val-00000.tar` (949 samples)
