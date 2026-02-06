#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from xiaomi sm4450-common
$(call inherit-product, device/xiaomi/sm4450-common/common.mk)

# Include the proprietary files flame-vendor.mk.
$(call inherit-product, vendor/xiaomi/flame/flame-vendor.mk)
