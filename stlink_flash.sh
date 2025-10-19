#!/bin/bash

#################################
# ST-Link Flash 烧写脚本
# 支持 macOS 和 Linux
# 只负责烧写，不涉及网络操作
#################################

set -e  # 任何命令失败时退出

# 颜色定义，用于输出提示信息
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 默认 hex 文件
DEFAULT_HEX="GD32C113V_EVAL.hex"
HEX_FILE="${1:-$DEFAULT_HEX}"

#################################
# 函数：打印信息
#################################
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

#################################
# 函数：检测操作系统
#################################
detect_os() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo "macos"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        echo "linux"
    else
        echo "unknown"
    fi
}

#################################
# 函数：检查 st-flash 是否存在
#################################
check_stflash() {
    if command -v st-flash &> /dev/null; then
        return 0  # 存在
    else
        return 1  # 不存在
    fi
}

#################################
# 函数：在 macOS 上安装 st-flash
#################################
install_stflash_macos() {
    print_info "在 macOS 上安装 st-flash..."
    
    # 检查 Homebrew 是否安装
    if ! command -v brew &> /dev/null; then
        print_error "请先安装 Homebrew: https://brew.sh"
        exit 1
    fi
    
    print_info "使用 Homebrew 安装 stlink..."
    brew install stlink
    print_success "st-flash 安装完成"
}

#################################
# 函数：在 Linux 上安装 st-flash
#################################
install_stflash_linux() {
    print_info "在 Linux 上安装 st-flash..."
    
    # 检测 Linux 发行版
    if [ -f /etc/debian_version ]; then
        # Debian/Ubuntu
        print_info "检测到 Debian/Ubuntu 系统"
        print_info "运行: sudo apt-get update && sudo apt-get install -y stlink-tools"
        sudo apt-get update
        sudo apt-get install -y stlink-tools
    elif [ -f /etc/redhat-release ]; then
        # RedHat/CentOS/Fedora
        print_info "检测到 RedHat/CentOS/Fedora 系统"
        print_info "运行: sudo yum install -y stlink-tools"
        sudo yum install -y stlink-tools
    elif [ -f /etc/arch-release ]; then
        # Arch Linux
        print_info "检测到 Arch Linux 系统"
        print_info "运行: sudo pacman -S stlink"
        sudo pacman -S stlink
    else
        print_error "不支持的 Linux 发行版，请手动安装 stlink-tools"
        exit 1
    fi
    
    print_success "st-flash 安装完成"
}

#################################
# 函数：检查 hex 文件是否存在
#################################
check_hex_file() {
    if [ ! -f "$1" ]; then
        print_error "找不到 hex 文件: $1"
        print_error "请检查文件是否存在，或使用: $0 /path/to/firmware.hex"
        exit 1
    fi
}

#################################
# 主程序开始
#################################

print_info "=========================================="
print_info "ST-Link Flash 烧写脚本"
print_info "=========================================="

# 检测操作系统
OS=$(detect_os)
print_info "检测到操作系统: $OS"

# 检查 st-flash 是否存在
if ! check_stflash; then
    print_warning "st-flash 命令不存在，准备安装..."
    
    case "$OS" in
        macos)
            install_stflash_macos
            ;;
        linux)
            install_stflash_linux
            ;;
        *)
            print_error "不支持的操作系统: $OS"
            exit 1
            ;;
    esac
else
    print_success "st-flash 已安装"
    st-flash --version
fi

# 检查 hex 文件
print_info "检查 hex 文件: $HEX_FILE"
check_hex_file "$HEX_FILE"
print_success "找到 hex 文件"

# 开始烧写
print_info "=========================================="
print_info "开始烧写固件..."
print_info "命令: st-flash --reset --freq=4000 --format ihex write $HEX_FILE"
print_info "=========================================="

st-flash --reset --freq=4000 --format ihex write "$HEX_FILE"

if [ $? -eq 0 ]; then
    print_success "=========================================="
    print_success "烧写完成！"
    print_success "=========================================="
else
    print_error "烧写失败！"
    exit 1
fi
