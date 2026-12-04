#
# Copyright (C) 2026 The LineageOS Project
# Copyright (C) 2026 RisingOS Revived
#
# SPDX-License-Identifier: Apache-2.0
#

# Shipping API level
# Stock my_manifest reports first_api_level=36 while MGVI vendor is Android 14 (target-level 8 / VNDK 34)
PRODUCT_SHIPPING_API_LEVEL := 34

# Virtual A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/vabc_features.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)
PRODUCT_VIRTUAL_AB_COMPRESSION_METHOD := lz4
PRODUCT_VIRTUAL_AB_COW_VERSION := 2

# Dynamic Partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_BUILD_SUPER_PARTITION := false

# A/B Updater
AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=erofs \
    POSTINSTALL_OPTIONAL_system=true

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_vendor=true \
    POSTINSTALL_PATH_vendor=bin/checkpoint_gc \
    FILESYSTEM_TYPE_vendor=erofs \
    POSTINSTALL_OPTIONAL_vendor=true

PRODUCT_PACKAGES += \
    otapreopt_script \
    update_engine \
    update_engine_sideload \
    update_verifier

# Boot Control HAL (prebuilt MTK AIDL boot HAL is in vendor; include AOSP fastbootd/recovery tools)
PRODUCT_PACKAGES += \
    android.hardware.boot-service.default_recovery \
    fastbootd

# Display / Graphics
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Audio
PRODUCT_PACKAGES += \
    android.hardware.audio.service \
    audio.r_submix.default \
    audio.usb.default \
    audio.bluetooth.default

# Bluetooth
PRODUCT_PACKAGES += \
    android.hardware.bluetooth.audio-impl

# Health (recovery)
PRODUCT_PACKAGES += \
    android.hardware.health-service.example_recovery

# MediaTek / Oplus Init & Rootdir
PRODUCT_PACKAGES += \
    fstab.mt6878 \
    fstab.enableswap \
    init.recovery.mt6878.rc

# NFC (TMS THN31 AIDL HAL in odm)
PRODUCT_PACKAGES += \
    com.android.nfc_extras \
    Tag

# Overlays (RRO)
PRODUCT_PACKAGES += \
    OnePlusPys110FrameworksOverlay \
    OnePlusPys110SettingsOverlay \
    OnePlusPys110SystemUIOverlay

# OPlus charger HAL bypass-charging control (QS tile + policy)
PRODUCT_PACKAGES += \
    OplusBypassCharge

# Power / Thermal / Sensors / Vibrator / Biometrics
# Provided by prebuilt MTK/Oplus AIDL HALs in vendor/odm.
# ColorOS declares fingerprint support in my_product, which AOSP does not read.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.fingerprint.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/android.hardware.fingerprint.xml

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# MediaTek IMS (VoLTE / VoNR / VoWiFi / ViLTE)
# Stock ColorOS ImsService.apk hard-depends on com.oplus.* private classes,
# so we inherit the clean AOSP-compatible vendor/mediatek/ims package when present.
$(call inherit-product-if-exists, vendor/mediatek/ims/ims.mk)

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/permissions/privapp-permissions-mtkims.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-mtkims.xml \
    $(LOCAL_PATH)/configs/sysconfig/com.mediatek.ims.config.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/sysconfig/com.mediatek.ims.config.xml

# Pace ccci_mdinit during MD1 bootup to prevent MRS/USIME NULL memcpy MPU_NOT_ALLOW race
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/init.pys110_modem.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/init.pys110_modem.rc \
    $(LOCAL_PATH)/scripts/pys110_modem_pace.sh:$(TARGET_COPY_OUT_SYSTEM_EXT)/bin/pys110_modem_pace.sh

# Inherit proprietary vendor tree
$(call inherit-product, vendor/oneplus/pys110/pys110-vendor.mk)
