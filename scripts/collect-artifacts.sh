#!/bin/sh
# =============================================================================
# 汇总固件产物到 release_out/
# 用法：collect-artifacts.sh <源码目录> <输出目录> [profile]
# =============================================================================
set -eu

SRC_DIR="${1:?missing source dir}"
OUT_DIR="${2:?missing output dir}"
PROFILE="${3:-zte_f7005mv3}"

mkdir -p "$OUT_DIR"

# ZTE 固件目录：bin/targets/zte/zx279133/
FW_DIR="$(find "$SRC_DIR/bin" -type d -path "*zte/zx279133" | head -n 1 || true)"
if [ -z "$FW_DIR" ]; then
    echo "[ERR] firmware dir not found under $SRC_DIR/bin" >&2
    exit 1
fi

echo "[INFO] firmware dir: $FW_DIR"

# 复制本板型固件（sysupgrade .bin + initramfs .itb）+ SHA256 校验和 + manifest
find "$FW_DIR" -maxdepth 1 -type f \
    \( -name "*${PROFILE}*-squashfs-sysupgrade.bin" \
       -o -name "*${PROFILE}*-initramfs.itb" \
       -o -name "SHA256SUMS*" \
       -o -name "*.manifest" \) -print |
    while read -r f; do
        cp -f "$f" "$OUT_DIR/"
    done

echo "[INFO] collected artifacts:"
ls -lh "$OUT_DIR"

# 生成 SHA256SUMS（覆盖目录内除校验文件本身外的全部产物），便于刷写前校验
cd "$OUT_DIR"
rm -f SHA256SUMS
sha256sum * | grep -v '^[0-9a-f]\{64\}  SHA256SUMS$' > SHA256SUMS
echo "[INFO] SHA256SUMS:"
cat SHA256SUMS
