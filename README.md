# OnePlus 5T Linux

这个仓库包含面向 OnePlus 5T（dumpling，Qualcomm Snapdragon 835 / MSM8998）的 Linux 内核源码和设备适配。当前启动配置使用 MSM DRM/DPU、DSI 与 Samsung S6E3FC1 面板驱动，并通过 Debian initramfs 提供 BusyBox shell 和 USB ADB。

## 当前启动画面

![OnePlus 5T initramfs 启动画面](Documentation/images/oneplus5t-initramfs.png)

截图通过 USB ADB 获取：使用 `adb exec-out cat /dev/fb0` 读取 framebuffer 原始数据，再依据 framebuffer 参数转换为 PNG。截图时分辨率为 1080×2160、32 bpp、stride 为 4352 字节。

## 编译工具链

内核使用 Android NDK 30 编译。setup_kernel.sh
