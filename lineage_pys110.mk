#
# Copyright (C) 2026 The LineageOS Project
# Copyright (C) 2026 RisingOS Revived
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common RisingOS / Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from pys110 device
$(call inherit-product, device/oneplus/pys110/device.mk)

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := lineage_pys110
PRODUCT_DEVICE := pys110
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := PYS110

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

# RisingOS Revived Flags
RISING_MAINTAINER := "Maintainer"
RISING_CHIPSET := "MediaTek Dimensity 7360 (MT6878)"
TARGET_ENABLE_BLUR := true
TARGET_SUPPORTS_QUICK_TAP := true
TARGET_USES_AOSP_RECOVERY := true
WITH_GMS := false

# Allow prebuilt APKs with mismatched uses-library declarations & keep adb root on userdebug
PRODUCT_BROKEN_VERIFY_USES_LIBRARIES := true
PRODUCT_NOT_DEBUGGABLE_IN_USERDEBUG :=

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="PYS110-user 17 UKQ1.231108.001 B.4219232-1b07f25-1ae59fc release-keys" \
    BuildFingerprint=OnePlus/PYS110/OP68F7L1:17/UKQ1.231108.001/B.4219232-1b07f25-1ae59fc:user/release-keys \
    DeviceName=OP68F7L1 \
    DeviceProduct=PYS110 \
    SystemDevice=OP68F7L1 \
    SystemName=PYS110
