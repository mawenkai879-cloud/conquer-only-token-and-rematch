#!/bin/bash
# Batch script to run all 3 Flickr30K ablation experiments sequentially
# Experiments: w/o CCL, w/o Rematch, w/o CCL&Rematch

SCRIPT_DIR="/mnt/mawk/CONQUER-main/ablation_f30k"
LOG_FILE="/mnt/mawk/CONQUER-main/ablation_f30k/batch_run.log"

echo "========================================" | tee -a $LOG_FILE
echo "Starting Flickr30K Ablation Experiments" | tee -a $LOG_FILE
echo "Time: $(date)" | tee -a $LOG_FILE
echo "========================================" | tee -a $LOG_FILE

# Experiment 1: w/o CCL
echo "" | tee -a $LOG_FILE
echo "[1/3] Running: w/o CCL (remove contrastive consistency loss)" | tee -a $LOG_FILE
echo "Start time: $(date)" | tee -a $LOG_FILE
cd /mnt/mawk/CONQUER-main
bash $SCRIPT_DIR/run_ablation_wo_ccl.sh 2>&1 | tee -a $LOG_FILE
echo "Finished: w/o CCL at $(date)" | tee -a $LOG_FILE
echo "---" | tee -a $LOG_FILE

# Experiment 2: w/o Rematch
echo "" | tee -a $LOG_FILE
echo "[2/3] Running: w/o Rematch (remove L2RM module)" | tee -a $LOG_FILE
echo "Start time: $(date)" | tee -a $LOG_FILE
cd /mnt/mawk/CONQUER-main
bash $SCRIPT_DIR/run_ablation_wo_rematch.sh 2>&1 | tee -a $LOG_FILE
echo "Finished: w/o Rematch at $(date)" | tee -a $LOG_FILE
echo "---" | tee -a $LOG_FILE

# Experiment 3: w/o CCL & Rematch
echo "" | tee -a $LOG_FILE
echo "[3/3] Running: w/o CCL & Rematch (only base TAL)" | tee -a $LOG_FILE
echo "Start time: $(date)" | tee -a $LOG_FILE
cd /mnt/mawk/CONQUER-main
bash $SCRIPT_DIR/run_ablation_wo_ccl_rematch.sh 2>&1 | tee -a $LOG_FILE
echo "Finished: w/o CCL & Rematch at $(date)" | tee -a $LOG_FILE
echo "---" | tee -a $LOG_FILE

echo "" | tee -a $LOG_FILE
echo "========================================" | tee -a $LOG_FILE
echo "All ablation experiments completed!" | tee -a $LOG_FILE
echo "End time: $(date)" | tee -a $LOG_FILE
echo "========================================" | tee -a $LOG_FILE
echo "" | tee -a $LOG_FILE
echo "Results saved in: /mnt/mawk/CONQUER-main/run_logs_flickr30k_ablation/" | tee -a $LOG_FILE
echo "Batch log saved in: $LOG_FILE" | tee -a $LOG_FILE
