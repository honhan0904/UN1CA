# Galaxy Tab S8+ 5G (`SM-X806B` / `gts8p`) — One UI 9.5 Port Checklist

Forked from `GoRhanHee-World/UN1CA` (`seventeen` branch, One UI 9 / Android 17).
Branch: `gts8p-oneui9.5`

## 1. Files you need to download / extract locally

1. **Target stock firmware (`SM-X806B`)**:
   - Download latest stock `SM-X806B` firmware (SamFW / Bifrost / Frija) — match your CSC (e.g. `XXV`).
   - Extract/verify from your device or stock firmware:
     - `ro.build.version.sdk` → update `TARGET_PLATFORM_SDK_VERSION` in `target/gts8p/config.sh`
     - `blockdev --getsize64 /dev/block/by-name/super` → `TARGET_SUPER_PARTITION_SIZE`
     - `blockdev --getsize64 /dev/block/by-name/cache` → `TARGET_CACHE_PARTITION_SIZE`
     - `lpdump /dev/block/by-name/super` → `TARGET_SUPER_GROUP_NAME` & `TARGET_QTI_DYNAMIC_PARTITIONS_SIZE`
     - Stock `floating_feature.xml` (`SEC_FLOATING_FEATURE_*`) → fill `# VERIFY` fields in `target/gts8p/config.sh`
     - Stock RIL XMLs (`pdpcnt-conf.xml`, `mtu-conf.xml`, `data/netmgr_config.xml`, `data/dsi_config.xml`) if needed for 4G/5G bring-up.
2. **Source firmware**:
   - **Recommended Step 1 (Bring-up test):** First build with the default `seventeen` source (`SM-S928N/KOO`, One UI 9.0 / Android 17) to confirm `gts8p` boots cleanly with your kernel.
   - **Step 2 (Upgrade to One UI 9.5):** Switch `SOURCE_FIRMWARE` in `unica/configs/qssi.sh` to a One UI 9.5 beta/release dump (`SM-S948B` / `S948BXXU6ZZKN`, or a One UI 9.5 Galaxy Tab firmware when available).
3. **Custom kernel (`5.10.226`, KernelSU-Next + SUSFS)**:
   - Use your existing `honhan0904/Samsung_Kernel_sm8450_common_gts8x` kernel built as an AnyKernel3 zip or `boot.img`.
   - Reference `wszz0304/UN1CA-c2q-hk-mods` for local kernel injection (`KERNEL_ZIP_BASE_URL=file://...`).

## 2. Build environment (Linux / WSL2 Ubuntu 22.04+)

```bash
git clone --recurse-submodules -b gts8p-oneui9.5 https://github.com/honhan0904/UN1CA.git
cd UN1CA
source buildenv.sh gts8p
# Check/set SOURCE_FIRMWARE & TARGET_FIRMWARE first, then:
unica download_fw
unica make_rom
```

## 3. Known One UI 9.5 tablet issues to handle after first boot

Based on `exs6rsict/oneui9.5-pipa` and `wszz0304/UN1CA-c2q-hk-mods`:

- **32-bit `zygote` bootloop**: Verify Tethering/APEX libs; if 32-bit libs are missing in One UI 9.5 source, switch to `zygote64`-only userspace and add an offline check before packing.
- **`HEX_PATCH` offset mismatches on One UI 9.5**: Add tolerant mode (`UNICA_HEX_TOLERANT=1` style) and byte-existence checks for VaultKeeper / Camera / framework patches.
- **Book Cover Hall sensor (`SW_LID`)**: Ensure `lid_behavior` is set so closing the folio sleeps the screen.
- **`SDHMS` crash in Maximum Battery Saver**: Null-safe patch in `PDSHandler` if `SDHMS` is removed/incompatible.
- **Tablet identity & Dolby**: Apply tablet identity / `dax-default.xml` from `gts8p` or `gts9` while keeping `SM-X806B` 5G RIL working.
- **MultiCSC**: Avoid hardcoding a single CSC that breaks Samsung Account login.
- **S-Pen & DeX**: Verify tablet DeX packages and S-Pen features if the donor firmware is a phone (`SM-S948B`).
