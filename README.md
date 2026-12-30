# OnePlus 5T Linux

面向 OnePlus 5T（dumpling，Qualcomm Snapdragon 835 / MSM8998）的 Linux 内核源码与设备适配。

## 构建

需要安装 Clang/LLVM、`abootimg`、`cpio`、`gzip` 及设备树编译工具（`dtc`）。

```sh
make msm8998_defconfig
make -j$(nproc)
```

顶层 Makefile 已默认设置 `ARCH=arm64`、`LLVM=1` 和 `CLANG_TRIPLE=aarch64-linux-gnu-`。

构建产物位于 `arch/arm64/boot/`：

- `Image.gz-dtb`：内核镜像与 `msm8998-oneplus-dumpling.dtb` 合并后的镜像
- `initramfs.cpio.gz`：打包后的 initramfs
- `boot.img`：可由设备 bootloader 加载的启动镜像

## 目录结构

- `arch/arm64/boot/dts/qcom/`：MSM8998 设备树（OnePlus 5T 对应 `msm8998-oneplus-dumpling.dts`）
- `arch/arm64/configs/msm8998_defconfig`：内核配置
- `arch/arm64/boot/initramfs/`：initramfs 根目录（`init` 脚本、BusyBox）
- `busybox/`：BusyBox v1.36.1 官方源码包、构建配置及 SHA-256 校验文件
- `drivers/`、`net/` 等：Linux 内核源码

## 组件来源与许可说明

本仓库中的 Linux 内核源码遵循 GPL-2.0 许可；仓库内还包含第三方组件（BusyBox），其适用独立许可，**不属于**内核的 GPL-2.0 许可范围。再分发时请遵守以下各项要求。

### Linux 内核与本仓库适配代码

- Linux 内核采用 **GPL-2.0** 许可，完整许可文本见仓库根目录 `COPYING` 及 `LICENSES/` 目录，各源文件中的 SPDX 标识同时适用。
- 本仓库对内核的设备树、配置及 `arch/arm64/boot/initramfs/init` 脚本等适配代码同样按 GPL-2.0 提供；再分发内核二进制时需按 GPL-2.0 提供对应的完整源代码。

### BusyBox

`arch/arm64/boot/initramfs/bin/busybox`（以及 `bin/`、`sbin/`、`usr/bin/`、`usr/sbin/` 中指向它的符号链接）为 BusyBox v1.36.1，用于提供 initramfs 中的 shell 与基础命令（包括 `init` 脚本中的 `telnetd`、`ifconfig` 等）。

- 许可：**GNU General Public License version 2 (GPL-2.0)**（部分组件可能适用其他兼容许可，详见源码包中的声明）。BusyBox 启动时会输出 `Licensed under GPLv2. See source distribution for detailed`。
- GPL-2.0 要求再分发 BusyBox 二进制时提供对应的完整源代码及控制编译的脚本/配置。为满足该义务，本仓库已随附：
  - 完整官方源代码：`busybox/busybox-1.36.1.tar.bz2`（未做修改，内含 `LICENSE` 许可文本），SHA-256：`b8cc24c9574d809e7279c3be349795c5d5ceb6fdf19ca709f80cde50e47de314`（校验文件 `busybox-1.36.1.tar.bz2.sha256`）。
  - 构建配置：`busybox/busybox-1.36.1.config`（`CONFIG_STATIC=y`，`CONFIG_CROSS_COMPILER_PREFIX="aarch64-linux-gnu-"`）。
- 复现构建：将 `busybox-1.36.1.config` 复制为源码目录下的 `.config`，在 Debian 12 环境下使用 `aarch64-linux-gnu-` 交叉工具链执行 `make` 即可；该二进制未使用 Debian 补丁或源码包。
- 该二进制为静态链接，内嵌 GNU C Library（glibc，**LGPL-2.1-or-later**），编译工具链为 GCC（Debian 12.2.0-14+deb12u1）12.2.0 。如公开发布二进制镜像，还需按 LGPL 对静态链接的要求提供可重链接形式（目标文件/构建脚本）或 glibc 对应源码。
- 若对 BusyBox 源码或配置做了修改，需一并提供修改后的源代码及构建脚本。

## 免责声明

本项目的内核与设备适配代码按“现状”提供，不附带任何明示或默示担保。刷机存在风险，请自行评估并承担相应后果。
