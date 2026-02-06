#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from mist device
$(call inherit-product, device/xiaomi/mist/device.mk)

# Device identifiers
PRODUCT_DEVICE := mist
PRODUCT_NAME := lineage_mist
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 26081RA18G
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="mist_global-user 17 CP2A.260605.016 OS4.0.9.0.XPUMIXM release-keys" \
    BuildFingerprint=Redmi/mist_global/mist:17/CP2A.260605.016/17OS4.0.261207.145509892.QCPEGL.S:user/release-keys \
    DeviceName=mist \
    DeviceProduct=mist_global

# GMS
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
