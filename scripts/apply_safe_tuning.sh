#!/usr/bin/env bash
set -euo pipefail

echo "=================================================================="
echo "  Applying Phase 2: Safe Silicon & Driver Performance Tuning"
echo "=================================================================="

# 1. Enable Persistence Mode to keep driver loaded & reduce latency
echo "[1/3] Enabling GPU persistence mode..."
sudo nvidia-smi -pm 1

# 2. Set Maximum Board Power Limit (366W on this RTX 3090, stock is 350W)
echo "[2/3] Setting power limit to 366W..."
sudo nvidia-smi -pl 366

# 3. Ensure GPU & Memory clocks are unlocked for dynamic P8 idle scaling
# (Locking clocks to P0/9751MHz pins idle draw at ~130W / 60C+)
echo "[3/3] Resetting GPU & memory clock locks for dynamic idle scaling..."
sudo nvidia-smi -rgc
sudo nvidia-smi -rmc

echo "=================================================================="
echo "  Current Tuning Status:"
echo "=================================================================="
nvidia-smi -q -d CLOCK,POWER | grep -E "Current Power Limit|Graphics|Memory|SM" | head -n 6
echo "==> Safe silicon tuning successfully applied."
