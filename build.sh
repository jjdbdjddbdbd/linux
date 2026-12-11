make ARCH=arm64 SUBARCH=arm64 CLANG_TRIPLE=aarch64-linux-gnu- LLVM=1 -j4 distclean
make ARCH=arm64 SUBARCH=arm64 CLANG_TRIPLE=aarch64-linux-gnu- LLVM=1 -j4 msm8998_defconfig
FIRMWARE_DIR=firmware
scripts/config --set-str EXTRA_FIRMWARE "a530_pfp.fw a530_pm4.fw a540_gpmu.fw2 a540_zap.b00 a540_zap.b01 a540_zap.b02 a540_zap.elf a540_zap.mdt cpp_firmware_v1_12_0.fw ipa_fws.b00 ipa_fws.b01 ipa_fws.b02 ipa_fws.b03 ipa_fws.b04 ipa_fws.elf ipa_fws.mdt tfa98xx.cnt"
scripts/config --set-str EXTRA_FIRMWARE_DIR "$FIRMWARE_DIR"
scripts/config --enable KERNEL_GZIP
scripts/config --enable ARCH_QCOM
scripts/config --enable COMMON_CLK_QCOM
scripts/config --enable OF
scripts/config --enable DEBUG_INFO_DWARF5
scripts/config --enable SCSI
scripts/config --enable SCSI_UFSHCD
scripts/config --enable SCSI_UFS_QCOM
scripts/config --enable PHY_QCOM_QMP
scripts/config --enable SERIAL_QCOM_GENI
scripts/config --enable SERIAL_QCOM_GENI_CONSOLE
scripts/config --enable QCOM_GENI_SE
scripts/config --enable SERIAL_EARLYCON
scripts/config --enable PRINTK
scripts/config --enable PSTORE
scripts/config --enable PSTORE_RAM
scripts/config --enable PSTORE_CONSOLE
scripts/config --enable BLK_DEV_INITRD
scripts/config --enable DEVTMPFS
scripts/config --enable DEVTMPFS_MOUNT
scripts/config --enable EXT4_FS
scripts/config --enable COMPAT
scripts/config --enable DRM_PANEL_SAMSUNG_S6E3FC1
scripts/config --enable PCI
scripts/config --disable EFI_ZBOOT
make ARCH=arm64 SUBARCH=arm64 CLANG_TRIPLE=aarch64-linux-gnu- LLVM=1 -j4 olddefconfig
make ARCH=arm64 SUBARCH=arm64 CLANG_TRIPLE=aarch64-linux-gnu- LLVM=1 -j4
