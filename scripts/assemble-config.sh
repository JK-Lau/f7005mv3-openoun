#!/bin/sh
# =============================================================================
# 拼装 OpenWrt/OpenONU .config
# 顺序：① 本 builder 目标板型种子 → ② 上游 OpenONU configs/zte.config → ③ F7005MV3 本机定制
#
# 用法：assemble-config.sh <源码目录> <builder 目录>
#   <源码目录>  CI 中克隆下来的 OpenONU 源码树根目录
#   <builder 目录> 本 builder 仓库根目录（含 configs/）
# =============================================================================
set -eu

SRC_DIR="${1:?missing source dir}"
BUILDER_DIR="${2:?missing builder dir}"
OUT="$SRC_DIR/.config"

[ -f "$BUILDER_DIR/configs/target.config" ] || { echo "[ERR] $BUILDER_DIR/configs/target.config missing"; exit 1; }
[ -f "$SRC_DIR/configs/zte.config" ] || { echo "[ERR] upstream $SRC_DIR/configs/zte.config missing"; exit 1; }
[ -f "$BUILDER_DIR/configs/f7005mv3.config" ] || { echo "[ERR] $BUILDER_DIR/configs/f7005mv3.config missing"; exit 1; }

{
    echo "# ===== 1. 目标板型（本 builder：ZTE F7005MV3 / ZX279133） ====="
    cat "$BUILDER_DIR/configs/target.config"
    echo
    echo "# ===== 2. 上游 ZTE 种子（克隆下来的 OpenONU configs/zte.config） ====="
    cat "$SRC_DIR/configs/zte.config"
    echo
    echo "# ===== 3. F7005MV3 本机定制（主题 / 附属应用 / 编译加速） ====="
    cat "$BUILDER_DIR/configs/f7005mv3.config"
} > "$OUT"

echo "[OK] .config assembled -> $OUT"
