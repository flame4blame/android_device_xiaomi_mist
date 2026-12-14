#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# API levels
BOARD_SHIPPING_API_LEVEL := 31
PRODUCT_SHIPPING_API_LEVEL := 34

# Boot animation
TARGET_SCREEN_HEIGHT := 1920
TARGET_SCREEN_WIDTH := 1080

# Overlay
PRODUCT_PACKAGES += \
    FrameworkResBreeze \
    SystemUIResBreeze

# Rootdir
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/init.breeze.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.breeze.rc

# Inherit from xiaomi sm4450-common
$(call inherit-product, device/xiaomi/sm4450-common/common.mk)

# Include the proprietary files breeze-vendor.mk.
$(call inherit-product, vendor/xiaomi/breeze/breeze-vendor.mk)
