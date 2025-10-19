# GD32 USB DFU Bootloader

🚀 A lightweight and efficient USB DFU (Device Firmware Update) bootloader implementation for GD32C113CBT6 microcontroller, built with modern CMake build system.

## 📋 项目概述

本项目是一个专为GD32C113CBT6微控制器设计的USB DFU引导加载程序，支持通过USB接口进行固件更新。项目采用现代化的CMake构建系统，针对嵌入式系统的资源限制进行了优化。

## ✨ 主要特性

- 🔌 **USB DFU标准兼容** - 支持标准DFU工具进行固件更新
- 🎯 **ARM Cortex-M4优化** - 专为GD32C113CBT6处理器优化
- 🛠️ **现代构建系统** - 使用CMake + Ninja构建
- 💾 **内存高效** - RAM使用率约17%，Flash使用率约16%
- 🔒 **可靠性设计** - 禁用动态内存分配，避免内存碎片
- ⚡ **实时性支持** - 兼容CMSIS-RTOS V2接口
- 🔧 **交叉编译支持** - 使用arm-none-eabi-gcc工具链

## 🛠️ 技术栈

| 组件 | 版本/类型 |
|------|-----------|
| **目标芯片** | GD32C113CBT6 (ARM Cortex-M4) |
| **工具链** | arm-none-eabi-gcc |
| **构建系统** | CMake 3.22+ |
| **构建工具** | Ninja |
| **USB库** | GD32 USB FS Library |
| **RTOS接口** | CMSIS-RTOS V2 |
| **编程语言** | C |

## 📁 项目结构

```
bootloader_dfu/
├── Core/                    # 核心应用代码
│   ├── Inc/                # 头文件
│   └── Src/                # 源文件
├── Drivers/                # 驱动程序
│   ├── CMSIS/              # CMSIS标准接口
│   └── GD32C11x_standard_peripheral/  # GD32标准外设库
├── Middlewares/            # 中间件
│   └── GD32C11x_usbfs_library/        # GD32 USB库
├── USB_DEVICE/             # USB设备相关
│   └── dev_firmware_update/           # DFU功能实现
├── cmake/                  # CMake配置文件
│   ├── gcc-arm-none-eabi.cmake       # GCC工具链配置
│   ├── starm-clang.cmake             # Clang工具链配置
│   └── gd32/                         # GD32特定配置
├── CMakeLists.txt          # 主CMake配置
├── CMakePresets.json       # CMake预设配置
├── GD32C113XX_FLASH.ld     # 链接脚本
└── stlink_flash.sh         # ST-Link烧录脚本
```

## 🚀 快速开始

### 环境要求

- **CMake** 3.22 或更高版本
- **Ninja** 构建工具
- **arm-none-eabi-gcc** 工具链
- **ST-Link** 调试器（用于烧录）

### 构建步骤

1. **克隆项目**
   ```bash
   git clone <repository-url>
   cd bootloader_dfu
   ```

2. **配置项目**
   ```bash
   cmake --preset Debug
   ```

3. **编译项目**
   ```bash
   cd build/Debug
   ninja
   ```

4. **烧录固件**
   ```bash
   # 使用提供的脚本
   ./stlink_flash.sh
   
   # 或手动烧录
   st-flash write build/Debug/gd32-usb-dfu-cmake.bin 0x8000000
   ```

### 构建输出

编译成功后，将在 `build/Debug/` 目录下生成以下文件：

- `gd32-usb-dfu-cmake.elf` - ELF可执行文件
- `gd32-usb-dfu-cmake.bin` - 二进制固件文件
- `gd32-usb-dfu-cmake.hex` - Intel HEX格式文件
- `gd32-usb-dfu-cmake.map` - 内存映射文件

## 📊 资源使用情况

| 资源类型 | 使用量 | 总容量 | 使用率 |
|----------|--------|--------|--------|
| **RAM** | 5.7 KB | 32 KB | 17.48% |
| **Flash** | 21 KB | 128 KB | 16.41% |

## 🔧 配置选项

### CMake预设

项目提供了预配置的CMake预设：

- **Debug** - 调试版本，包含调试信息
- 可根据需要添加Release等其他预设

### 编译器选项

- 优化级别：`-Os` (大小优化)
- 调试信息：`-g3` (完整调试信息)
- 警告级别：`-Wall -Wextra`
- 标准：C99

## 🔌 USB DFU使用

### 进入DFU模式

1. 按住特定按键组合或满足特定条件
2. 设备将以DFU模式重新枚举
3. 主机可识别为DFU设备

### 固件更新

使用标准DFU工具进行固件更新：

```bash
# 使用dfu-util工具
dfu-util -a 0 -s 0x08000000 -D firmware.bin

# 或使用其他DFU兼容工具
```

## 🐛 已知问题

- **编译警告**: `drv_usb_core.c` 中存在两个关于 `'packed' attribute ignored` 的警告，这些是GD32官方库的问题，不影响功能
- 警告位置：第177行和第200行的 `usb_txfifo_write` 和 `usb_rxfifo_read` 函数

## 🤝 贡献指南

1. Fork 本项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建 Pull Request

## 📝 编码规范

- 遵循嵌入式C编码规范
- 禁止使用动态内存分配
- 优先使用早返回模式
- 遵循SOLID设计原则
- 保持代码简洁高效

## 📄 许可证

本项目采用 [MIT License](LICENSE) 许可证。

## 🙏 致谢

- GigaDevice 提供的GD32标准外设库和USB库
- ARM 提供的CMSIS标准接口
- 字节跳动 Trae AI 编辑器

## 📞 联系方式

如有问题或建议，请通过以下方式联系：

- 创建 [Issue](../../issues)
- 提交 [Pull Request](../../pulls)

---

⭐ 如果这个项目对您有帮助，请给它一个星标！