#!/bin/bash

# --- SILENT PRE-BUILD PATCHING ---
if [ ! -d "external/gflags" ]; then
    git clone https://android.googlesource.com/platform/external/gflags/ -b android-12.1.0_r4 external/gflags > /dev/null 2>&1
fi

if [ -d "bootable/recovery" ]; then
    cd bootable/recovery
    git apply ../../device/transsion/mt6789-common/patches/0001-Change-haptics-activation-file-path.patch > /dev/null 2>&1
    cd ../../
fi
