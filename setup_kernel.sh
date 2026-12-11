make ARCH=arm64 SUBARCH=arm64 CLANG_TRIPLE=aarch64-linux-gnu- LLVM=1 -j4 distclean
make ARCH=arm64 SUBARCH=arm64 CLANG_TRIPLE=aarch64-linux-gnu- LLVM=1 -j4 msm8998_defconfig
./scripts/config --enable ARCH_QCOM
./scripts/config --enable COMMON_CLK_QCOM
./scripts/config --enable OF
./scripts/config --enable DEBUG_INFO_DWARF5
./scripts/config --enable SCSI
./scripts/config --enable SCSI_UFSHCD
./scripts/config --enable SCSI_UFS_QCOM
./scripts/config --enable PHY_QCOM_QMP
./scripts/config --enable SERIAL_QCOM_GENI
./scripts/config --enable SERIAL_QCOM_GENI_CONSOLE
./scripts/config --enable QCOM_GENI_SE
./scripts/config --enable SERIAL_EARLYCON
./scripts/config --enable PRINTK
./scripts/config --enable PSTORE
./scripts/config --enable PSTORE_RAM
./scripts/config --enable PSTORE_CONSOLE
./scripts/config --enable BLK_DEV_INITRD
./scripts/config --enable DEVTMPFS
./scripts/config --enable DEVTMPFS_MOUNT
./scripts/config --enable EXT4_FS
./scripts/config --enable COMPAT
./scripts/config --enable DRM_PANEL_SAMSUNG_S6E3FC1
./scripts/config --enable PCI
make ARCH=arm64 SUBARCH=arm64 CLANG_TRIPLE=aarch64-linux-gnu- LLVM=1 -j4 olddefconfig
make ARCH=arm64 SUBARCH=arm64 CLANG_TRIPLE=aarch64-linux-gnu- LLVM=1 -j4
make ARCH=arm64 SUBARCH=arm64 CLANG_TRIPLE=aarch64-linux-gnu- LLVM=1 -j4 Image.gz
cat arch/arm64/boot/Image.gz arch/arm64/boot/dts/qcom/msm8998-oneplus-dumpling.dtb > Image.gz-dtb
