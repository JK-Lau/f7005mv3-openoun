# 更新日志

> 自动记录每日构建对应的 `OpenONU/OpenONU` 上游与 `anothaDev/luci-theme-vantage` 主题提交变更。

## 2026-12-26 · `cea63ed` / Vantage `ddccdf3` · OpenONU-cea63ed-Vantage-ddccdf3

**OpenONU 上游**

- `77faf17` Upgrade all 4 platforms to Linux 7.4 Final, add ZX279128/VSOL/SK-D847N/F7615TV3, native L2B offload, USB3/auto-mount, DAE+Honk eBPF
- `7e9b2b3` ci(airoha): fix u-boot-* Kconfig symbol prefix for AN7583 VSOL V2902A-S
- `c3de872` zx279128: fix deferred KERNEL_BUILD_DIR initramfs path and split standalone workflow
- `3220292` airoha: order native L2B PPE offload patch after 999-05 (999-06, 429/429 E2E verified)
- `ca4ccf9` vmlinux-btf & mt7615: fix Make double-expansion via shell helpers and include linux/hex.h for Linux 7.4
- `6f3c2c0` ci(zte): add publish_from_run_id fast-path and update 17-profile release notes
- `e1b0be5` airoha-en7572: remove unused validate label (-Werror=unused-label)
- `02a4a9e` scripts: recognize upstream luci-app-upnp nftables counter regex fix in patch-feeds.py
- `d6a2132` vmlinux-btf: compile shadow BTF objects via Linux 7.4 Kbuild
- `e280bd4` rtl9617c: build tailscale as =m .apk to keep all 10 FIT .itb < 48 MiB
- `cea63ed` airoha-pond: port ME 332 enhanced security, ANI-G/ONU-G Test, and ONU-G Reboot (70/70 tests)

**Vantage 主题**

- 与上次构建一致，无新增提交。

## 2026-12-24 · `3382c1d` / Vantage `ddccdf3` · OpenONU-3382c1d-Vantage-ddccdf3

**OpenONU 上游**

- 与上次构建一致，无新增提交。

**Vantage 主题**

- 与上次构建一致，无新增提交。

## 2026-12-24 · `3382c1d` / Vantage `ddccdf31` · OpenONU-3382c1d-Vantage-ddccdf31

**OpenONU 上游**

- 首次记录构建基线：`OpenONU/OpenONU@3382c1d48cdbc25c2eb84fd86a4d7ba9f71a0ca9`

**Vantage 主题**

- 首次记录构建基线：`anothaDev/luci-theme-vantage@ddccdf3108eebf44edc9e320734b8a24f5a98160`
