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

# Init
$(call soong_config_set_bool,XIAOMI_SM4450,HAS_INIT_BOOT,true)

# Overlay
PRODUCT_PACKAGES += \
    FrameworkResMist \
    FrameworkResMistCN \
    FrameworkResMistGL

# Inherit from xiaomi sm4450-common
$(call inherit-product, device/xiaomi/sm4450-common/common.mk)

# Include the proprietary files mist-vendor.mk.
$(call inherit-product, vendor/xiaomi/mist/mist-vendor.mk)
