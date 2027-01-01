# 更新日志

> 自动记录每日构建对应的 `OpenONU/OpenONU` 上游与 `anothaDev/luci-theme-vantage` 主题提交变更。

## 2027-01-02 · `aef5fc5` / Vantage `5acb19b` · OpenONU-aef5fc5-Vantage-5acb19b

**OpenONU 上游**

- `99a60f0` pon: fix Huawei/ZTE OLT compat across Airoha, RTL9617C & ZTE + add G7615V2 FTTR
- `3899e69` scripts: update patch-feeds.py for rtl9617c-packages 58855958 (pon-control r23 & native iptv-v2 deps)
- `a65bc79` scripts: include <linux/hex.h> in rtl9617c qos-v2 dpi_proc.c for mac_pton on Linux 7.4
- `20663f0` kernel/pon/zte: fix Linux 7.4 honk uname, Huawei ME 350/373 + ME 332 auto HMAC, ZTE IPTV PPPoE & Wi-Fi
- `fab03a5` chore: remove stray scripts/__pycache__
- `c428b74` zte-pon-tools: r34 wire ME 350 Attr 7 (0x0200), hex overrides & ME 332 attr1 log; honk: r2 UI hint
- `703f3e5` airoha/rtl9617c/zte/fw4: fix AN7583 SRAM/L2B bridge offload, AN7581 GSW polling, RTL9617C WFO r21, ZTE MT76 WOE & Huawei ME 350
- `308c56b` zte: restore Linux 7.4 DWC PCIe macros (242) and br_fdb_dst_port (428)
- `afc45d2` bcmbca: integrate Broadcom BCM685xx (TEWA-1108V) + U-Boot & tools on Linux 7.4
- `39c8625` bcmbca: use kmod-nft-bridge instead of non-existent kmod-nf-conntrack-bridge
- `61b433b` hostapd: refresh patch 821 against upstream ap_sta_set_authorized_flag()
- `9593a66` netfilter/bcmbca: fix DSA untag-PVID bridge VLAN flow offload and Linux 7.4 PHY fixup API
- `d24335f` docs: add GitHub Pages landing site and OpenFIR sister-project showcase
- `80a500a` openssl/bcmbca: fix ZTE cryptodev.h build dep and BCM685xx Linux 7.4 cpufreq max_freq_req
- `6464833` mt76: use dev->mt76.tx_lock in mt7915_remove_interface for e64dbfa6
- `ff5c606` ci(bcm685xx): verify honk-core binary and bcm6856-fxs.ko module names
- `1fbdb77` docs(pages): add comprehensive upstream flashing guides for all 46 ONUs
- `233d68f` zte: pcie-zx279133: fix ZX279133 dual-HIF MT7916 link drop and D3cold regression (#31)
- `4745df7` kernel: refine DSA bridge PVID flowtable check and XTX C-series table order
- `0b25306` airoha: fix AN7583 offload/overlay/debug/pciephy issues and broadcast PLOAMd log
- `c612f36` rtl9617c: sync WFO r25 / rtw89 85a14233 fixes and guard nf_flow_table_cleanup(NULL)
- `2263808` zte: fix ZX279133 post-SER WOE TKPLA resync and enable 500-1000 MHz CPUFreq
- `beb5d98` luci-theme-openonu: allow disabling live telemetry via UCI and auto-hide off-theme
- `2a723cf` ci: update Airoha, RTL9617C, and ZTE release notes for latest fixes
- `c71cff1` airoha: vsol_v2902a-s: bind GPIO15 as EN7572 TX_DISABLE (pon_tx_disable_gpio)
- `35fe298` luci-theme-openonu: fix multi-select dropdown overflow, viewport clamping, and wide tables (r7)
- `dbf7b9b` luci-theme-openonu: r8 unified 3-tab homepage Live Status Center
- `a1a4299` zte, mt76: align ZX279133/ZX279132 WOE 0-CPU stack with ZWRT@0202a35
- `3748e96` mtd, zte, mt76: fix G7615 V1 linux,ubi ROOT_DEV hijack (#47) and mt76 tx.c brace
- `aef5fc5` rtl9617c: fix WFO PE Data Bus Error on Linux 7.4 and NI -EBUSY recovery leak (#48)

**Vantage 主题**

- `96493ca` Add Polish (pl) translations for all six packages (#349)
- `2348890` Keep distinct per-VLAN FDB ages on trunk ports (#350)
- `5e3c757` Add a Wi-Fi walk test to the client drawer (#337)
- `22facc7` Use hw-tc-offload parent device counters for non-bridge VLAN uplinks (#348)
- `5f2709a` Keep Wi-Fi walk samples on the confirmed association (#352)
- `54fca84` Keep VLAN uplink counters separate across shared links and failover (#351)
- `9406ea0` Limit dashboard restyles and reuse chart hover content (#353)
- `7b978b5` Preserve VLAN host ages while sharing identical bridge reads (#355)
- `be64895` Rotate switch probes within the existing time budget (#357)
- `4a33414` Feed production-shaped traffic samples to the static demo (#354)
- `9dfe5af` Bound traffic scans after cache failures and skip unused flow state (#356)
- `d8ca712` Keep slow polls independent and bound wide uplink reads (#359)
- `bbd1289` Check the complete Vantage package set before confirming an upgrade (#360)
- `97d99ff` Use fresh, attributable samples from paired access points (#361)
- `b2e5e4e` Stagger paired AP fetches and share interface checks within a tick (#362)
- `9ba4512` Show upstream details and active connections in Network path (#363)
- `3665a4c` Load the Wi-Fi walk test when needed (#364)
- `030c033` Ignore USB bus speed on cellular uplinks (#358)
- `03de2eb` Complete the six Vantage language catalogs (#365)
- `0006c70` Keep dashboard labels independent of translation load order (#366)
- `274a3b3` Document the dashboard fixes and available language packages (#367)
- `bf45aba` Command palette: mention devices when the page answers vantage:palette (#368)
- `84c2809` Clients: add sort order, direction and By network toggle on narrow cards (#369)
- `2170882` Dashboard: add local Support summary preview and copy drawer (#370)
- `e9f9f93` Show known proxy suites in the network path (#371)
- `827bb96` Theme: add predefined palettes and custom colour overrides (#372)
- `fcf4ebc` Add opt-in hover-to-open for the collapsed desktop sidebar (#373)
- `2f7d5bd` Complete the six Vantage language catalogs for 1.5 (#375)
- `98e8712` Fall back to station rate sum for offloaded AP rates (#374)
- `540f96b` Keep native colour pickers usable in WebKit (#377)
- `4cfab6e` Refresh the Vantage 1.5 showcase and demo (#376)
- `852be56` Keep Appearance labels and swatches together on phones (#378)
- `22ef2e7` Keep the dashboard inside narrow screens with translated labels (#379)
- `a9261f5` Prepare Vantage 1.5.0 (#380)
- `dd8c9ef` Pin the Vantage 1.5.0 package checksums (#381)
- `3d05cdd` Expand form shortcuts in the hover flyout (#382)
- `3e4dca2` Follow a better kernel default on another active WAN (#383)
- `0d30f70` Prepare Vantage 1.5.1 (#384)
- `85cc1f3` Pin the Vantage 1.5.1 package checksums (#385)
- `f208cd3` Style Proton2025 Temperature chart and controls under Vantage (#387) (#389)
- `26d3a7e` Theme: reorder pinned pages in the sidebar (#386) (#391)
- `1a7b5f2` Recognise AmneziaWG tunnels on the network path (#346) (#390)
- `1a8b0a7` Prefer subnet-matching VLAN across age skew on the same trunk port (#347) (#395)
- `b990ca3` Omit stopped standalone sing-box and superseded mihomo proxy badges (#388) (#396)
- `f798dec` Match wide WireGuard and UPnP default width to the 3-column Clients stack (#388) (#397)
- `6f5e8a4` Show ShellCrash status in Network path and Uplink drawer (#398) (#399)
- `c7e7027` Check shared WAN and LAN port rates per direction under flow offloading (#166) (#394)
- `435a7aa` Infer recent association moves across paired access points (#310) (#392)
- `237dda4` Add read-only uplink load-balancer providers on the network path (#312) (#393)
- `f7fd2a6` Prepare Vantage 1.5.2 (#400)
- `47afc62` Theme: add sidebar icons for missing OpenWrt/ImmortalWrt pages and common plugins (#403)
- `fa901d9` Detect non-procd PassWall and PassWall 2 in luci.vantage proxies (#404)
- `a57525f` Pin the Vantage 1.5.2 package checksums (#405)
- `61d285b` Theme: add a sidebar icon for Advanced Reboot (#408)
- `5f54e14` Keep Wired count stable when a Wi-Fi client leaves a paired AP (#410)
- `297ea7d` Isolate proxy paths in libuci plugin fixture and handle long TMPDIR (#411)
- `36d8b25` Read non-duplicate /sys/class/hwmon temperature sensors in luci.vantage thermal (#412)
- `64de3b4` Bring the roadmap up to date with 1.5.2 (#413)
- `0fcc257` Name IPv4 when an uplink provider sends only its IPv4 share (#414)
- `6626ee7` Count a client away for over five minutes as a new join (#415)
- `9f4ab96` Wait for Chromium's helpers before removing the E2E profile (#416)
- `c3dbc75` Tighten the updater, pairing and CI after two security reviews (#420)
- `5acb19b` Prepare Vantage 1.5.3 (#421)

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
