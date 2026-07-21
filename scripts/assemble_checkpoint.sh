#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
checkpoint_dir="$repo_root/checkpoints/flickr30k_token_rematch"
output="$checkpoint_dir/best.pth"
expected="ff32c406e0cb6e632a9e9e98b2a069ae645055e8fd83ceeef7802ac75e87ee33"

cat "$checkpoint_dir"/best.pth.part-* > "$output"
echo "$expected  $output" | sha256sum --check
printf 'Checkpoint assembled: %s\n' "$output"
