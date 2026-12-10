#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# API levels
BOARD_SHIPPING_API_LEVEL := 202404
PRODUCT_SHIPPING_API_LEVEL := 36

# Boot animation
TARGET_SCREEN_HEIGHT := 2396
TARGET_SCREEN_WIDTH := 1080

# Fingerprint
PRODUCT_PACKAGES += \
    libudfpshandler

# Init
$(call soong_config_set_bool,XIAOMI_SM4450,HAS_INIT_BOOT,true)

# Overlay
PRODUCT_PACKAGES += \
    FrameworkResMist \
    FrameworkResMistCN \
    FrameworkResMistGL

# pKVM
$(call inherit-product, packages/modules/Virtualization/apex/product_packages.mk)

# Rootdir
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/init.mist.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.mist.rc

# Inherit from xiaomi sm4450-common
$(call inherit-product, device/xiaomi/sm4450-common/common.mk)

# Include the proprietary files mist-vendor.mk.
$(call inherit-product, vendor/xiaomi/mist/mist-vendor.mk)
