#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"
set -e

LOG_DIR=/mnt/mawk/CONQUER-main/table_batch_logs
mkdir -p "$LOG_DIR"

run_one() {
  local script_path="$1"
  local tag="$2"
  local log_file="$LOG_DIR/${tag}_$(date +%Y%m%d_%H%M%S).log"
  echo "[BATCH] Starting $tag"
  bash "$script_path" > "$log_file" 2>&1
  echo "[BATCH] Finished $tag -> $log_file"
}

run_one /mnt/mawk/CONQUER-main/run_f30k_table_baseline_no_token_no_fusion.sh baseline_no_token_no_fusion
run_one /mnt/mawk/CONQUER-main/run_f30k_table_baseline_no_token_fusion.sh baseline_no_token_fusion
run_one /mnt/mawk/CONQUER-main/run_f30k_table_token_only.sh token_only
run_one /mnt/mawk/CONQUER-main/run_f30k_table_token_fusion.sh token_fusion
