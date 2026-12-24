# OpenONU・ZTE F7005MV3 云编译（每周六同步 / Vantage / Release）

> 每周六凌晨 **02:22（北京时间）** 同步 `OpenONU/OpenONU@main` 与 `anothaDev/luci-theme-vantage` 最新源码并编译 `zte_f7005mv3`，发行 Release 并更新 `CHANGELOG.md`。默认 Vantage、预留 Design，不使用编译缓存。
>
> 本仓库主要以作者本人自用为主，配置与固件按个人设备需求定制；他人使用时请核对机型（ZTE ZXHN F7005MV3 / ZX279133）与分区布局，酌情参考。

## 1. 基线

| 项目 | 内容 |
| --- | --- |
| 设备 | ZTE F7005MV3，ZX279133（Cortex-A53 aarch64），512MB RAM / 256MB NAND |
| target / profile | `zte/zx279133`，`zte_f7005mv3`（nand-ubi） |
| 上游 | [OpenONU/OpenONU](https://github.com/OpenONU/OpenONU)，ImmortalWrt 25.12 / Linux 7.4 |
| 产物 | `*-squashfs-sysupgrade.bin` + `*-initramfs.itb` + `SHA256SUMS` + `*.manifest` |

## 2. 内置主题与应用

- **Vantage**（[anothaDev/luci-theme-vantage](https://github.com/anothaDev/luci-theme-vantage)，跟随最新 `main`）：`luci-theme-vantage`、`luci-app-vantage` 及 `-aps`、`-traffic`、`-tailscale`、`-updater` 全部内置，简体中文语言包随 `CONFIG_LUCI_LANG_zh_Hans` 一并编入；首启由 `files/etc/uci-defaults/99_luci-theme-vantage` 设为默认。
- **Design**（[0x676e67/luci-theme-design](https://github.com/0x676e67/luci-theme-design) `js` 分支 ucode 版）：编入固件、可切换，非默认；`main` 为 lua 版，勿用。Design 不作为 feed，CI 克隆到 `package/luci-theme-design/`。上游 `luci-theme-openonu` 保留。

## 3. 触发与发行

- **定时**：每周六 **02:22（北京时间）**（`cron: 22 18 * * 5`，UTC 周五 18:22）自动同步最新上游并编译。
- **手动**：**Actions → Build F7005MV3 (OpenONU weekly / Vantage / Release) → Run workflow**；推送 `main` 的构建配置改动也会触发（日志提交不会）。
- 编译成功后**自动发行 GitHub Release**（标记 latest），Release 说明与 `CHANGELOG.md` 分别列出自上次构建以来 `OpenONU/OpenONU` 上游与 `anothaDev/luci-theme-vantage` 主题的提交变更，并更新 `configs/last-built.json` 作为下次日志起点。
- 不使用 ccache / Actions 缓存，每次全量编译约 45～90 分钟，保证固件与上游最新状态一致。

| 手动参数 | 默认 | 说明 |
| --- | --- | --- |
| `upstream_ref` | `main` | OpenONU 上游分支 / 标签 / SHA，默认最新 |
| `create_release` | `true` | 发行 GitHub Release，否则仅上传 Actions artifact |
| `check_only` | `false` | 只校验配置，不下载源码、不编译 |

## 4. 仓库结构

```
.github/workflows/build-f7005mv3.yml   # 每周六同步编译与发行 Release
scripts/prepare-build-env.sh           # 装编译依赖（无 ccache）
scripts/assemble-config.sh             # 拼装 .config
scripts/collect-artifacts.sh           # 汇总产物
scripts/gen_changelog.py               # 生成 Release 说明与 CHANGELOG.md
configs/target.config                  # 板型种子
configs/f7005mv3.config                # 构建选项 / 主题包 / 依赖
configs/last-built.json                # 上次构建的上游与主题 SHA
feeds.overlay.conf                     # 外部 feeds 叠加层（Vantage 跟随 latest）
files/etc/uci-defaults/99_luci-theme-vantage  # 默认主题切 Vantage
CHANGELOG.md                           # 上游与主题提交变更日志
README.md                              # 本说明
```

`.config` 拼装顺序：`target.config` → 上游 `configs/zte.config` → `f7005mv3.config`，后者覆盖前者。

## 5. 主题切换

默认 Vantage；LuCI「系统 → 语言和样式」可在 Vantage / Design / OpenONU 间切换。SSH：

```
uci set luci.main.mediaurlbase='/luci-static/vantage'   # Vantage
uci set luci.main.mediaurlbase='/luci-static/design'    # Design
uci commit luci
```

## 6. 注意事项

- 有线 ONU，无线 / 站点卡片自动隐藏；tailscale 瓷砖不含 tailscale 本体；`-traffic` 上游标注实验性。
- 刷机前备份 `bosa/factory/ri` 等校准分区，核对 SHA256；建议先 `initramfs.itb` 内存启动验证光口网口。
