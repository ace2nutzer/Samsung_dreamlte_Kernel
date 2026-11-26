#!/bin/bash

set -e
trap 'echo; echo FAILED; echo' ERR

# SETUP
SOURCE_PATH=$HOME/Samsung_dreamlte_Kernel

# Returns 1 for HDD (rotational), 0 for SSD/NVMe (non-rotational)
HDD=$(cat /sys/block/$(lsblk -no pkname $(df --output=source . | tail -1))/queue/rotational 2>/dev/null || echo 0)
N=$(($(nproc) + HDD))

cd $SOURCE_PATH
make -j$N clean
make -j$N mrproper

echo
echo DONE
echo
