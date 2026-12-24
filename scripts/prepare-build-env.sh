#!/bin/sh
# =============================================================================
# CI 主机环境准备：清理磁盘空间 + 安装 OpenWrt/OpenONU 编译依赖
# 对应 OpenONU README 4.2 节的本地编译依赖清单（不使用 ccache 缓存）。
# 用法：prepare-build-env.sh
# =============================================================================
set -eu

echo "===== 1. 清理宿主磁盘（.NET / Android SDK / GHC / conda / Docker 等） ====="
sudo rm -rf \
    /usr/share/dotnet \
    /usr/local/lib/android \
    /opt/ghc \
    /opt/hostedtoolcache \
    /opt/conda \
    /usr/local/share/boost \
    /usr/local/.ghcup 2>/dev/null || true
sudo docker system prune -af --volumes 2>/dev/null || true

echo "===== 2. apt 更新 ====="
sudo apt-get update -y

echo "===== 3. 安装编译依赖 ====="
sudo apt-get install -y --no-install-recommends \
    build-essential clang llvm lld dwarves flex bison g++ gawk gettext git \
    libncurses-dev libssl-dev libelf-dev libdw-dev libzstd-dev zlib1g-dev \
    python3-dev python3-setuptools python3-pyelftools swig rsync unzip \
    wget curl file time xsltproc zstd xz-utils cmake ninja-build pkg-config \
    cpio bc kmod libgnutls28-dev uuid-dev \
    device-tree-compiler u-boot-tools

echo "===== 4. 磁盘余量 ====="
df -h /

echo "[OK] host environment ready"
