# RisingOS Revived Device Tree for OnePlus Turbo 6X (`pys110`)

Generated from stock firmware **ColorOS `PYS110_16.0.5.1307(CN01) A.51`** (`OnePlus/PYS110/OP68F7L1:16/UKQ1.231108.001/B.11f35db_1527e1e_1385a13:user/release-keys`).

## Device Specifications

| Component | Details |
| :--- | :--- |
| **Model / Codename** | OnePlus Turbo 6X (`PYS110` / internal `OP68F7L1`, board `RM6878`, project `26871`) |
| **SoC** | MediaTek Dimensity 7360 (`MT6878` / `MT6878_7360_SUPER`) |
| **Userspace ABI** | 64-bit only (`arm64-v8a`, `zygote64`) |
| **Kernel** | Prebuilt GKI `6.1.157-android14-11-o-g9f3e0d04f8d6` (Boot Header v4, `init_boot` + `vendor_boot` + `dtbo`) |
| **Stock Android / Vendor** | Android 16 (SDK 36) System / Android 14 (VNDK 34, VINTF target-level 8) MGVI Vendor |
| **Display** | 6.72" 1080x2400 @ 480 dpi, 120 Hz, AOD, center punch-hole |
| **Battery** | 7000 mAh |
| **Connectivity / Peripherals** | Dual-SIM 5G DSDS, MediaTek Wi-Fi/BT/GNSS (`conninfra_mt6653`), TMS `THN31` NFC + eSE, Trustonic TEE |
| **Partitions** | Virtual A/B (LZ4, COW v2), Dynamic Super Partition (`main`, 15.75 GiB), EROFS |

## Usage in RisingOS Revived (Android 16)

1. Copy or symlink both generated trees into your RisingOS Revived source root:
   ```bash
   cp -a device/oneplus/pys110 <RISING_ROOT>/device/oneplus/pys110
   cp -a vendor/oneplus/pys110 <RISING_ROOT>/vendor/oneplus/pys110
   ```

2. Ensure MediaTek & Oplus dependencies are synced (see `lineage.dependencies`):
   - `hardware/mediatek`
   - `hardware/oplus`
   - `device/mediatek/sepolicy_vndr`
   - `vendor/mediatek/ims` *(for VoLTE / VoNR / VoWiFi — stock ColorOS `ImsService.apk` depends on `com.oplus.*` private framework classes and cannot be used directly on AOSP/RisingOS)*

3. Build RisingOS Revived:
   ```bash
   source build/envsetup.sh
   riseup pys110 userdebug
   rise b
   ```
   *(Or standard Lineage/AOSP commands: `lunch lineage_pys110-bp2a-userdebug && mka bacon`)*

## First Bringup Notes & Caveats

Because this tree is generated offline from the stock ColorOS 16 OTA package without a live compile/boot cycle on-device yet, expect standard initial bringup adjustments:

1. **Prebuilt Vendor / VNDK 34 vs Android 16 System**:
   - Stock ColorOS 16 runs Android 16 system on top of a MediaTek MGVI Android 14 (`target-level="8"`, VNDK 34) vendor.
   - `PRODUCT_SHIPPING_API_LEVEL := 34` and `BOARD_VNDK_VERSION := current` are configured; if `checkvintf` flags any missing or extra vendor HALs during build, adjust `vintf/manifest.xml` or `vintf/device_framework_matrix.xml`.
2. **Duplicate / Conflicting Vendor Files**:
   - All stock `vendor/` and `odm/` proprietary files are included in `vendor/oneplus/pys110/pys110-vendor.mk`.
   - If a RisingOS/AOSP built-in module (e.g. `android.hardware.audio.service`, `android.hardware.bluetooth.audio-impl`, `wpa_supplicant`, `hostapd`) collides with a `PRODUCT_COPY_FILES` entry in `pys110-vendor.mk`, remove the duplicate entry from either `device.mk` or `pys110-vendor.mk` depending on whether you want the AOSP or stock binary.
3. **SELinux**:
   - `SELINUX_IGNORE_NEVERALLOWS := true` is enabled for initial bringup. Boot permissive (`androidboot.selinux=permissive` in `BOARD_KERNEL_CMDLINE`) during first bringup, collect `avc: denied` logs via `adb logcat` / `dmesg`, and refine `sepolicy/vendor/` before switching to enforcing.
4. **Oplus-specific Features (UDFPS / Alert Slider / Fast Charge / Camera)**:
   - Stock Oplus AIDL HALs (`vendor.oplus.hardware.*`) are copied into `odm/`, and `hardware/oplus` is imported in `Android.bp`.
   - Custom RisingOS/Oplus integrations (fingerprint UDFPS dimming, HBM, SuperVOOC charging status, Oplus camera) may need additional glue in `hardware/oplus` or `device/oneplus/pys110/overlay/`.
5. **Flashing & AVB**:
   - `BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3` disables verity/verification for unlocked bootloaders. Never re-lock the bootloader with custom images.
