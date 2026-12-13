#!/usr/bin/env bash

if [ ! -e "KernelSU/kernel/setup.sh" ]; then
    git clone --depth=1 --branch v0.9.5 https://github.com/tiann/KernelSU.git KernelSU
    if [[ $BUILD_SUSFS == 'true' && $BUILD_KERNEL_KSU == 'true' ]]; then
        patch -d KernelSU -p1 < 10_enable_susfs_for_ksu.patch
    fi
fi
