#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/flame

# Display
TARGET_SCREEN_DENSITY := 320

# Recovery
TARGET_RECOVERY_FSTAB := device/xiaomi/sm4450-common/rootdir/etc/fstab.default

# Vendor security patch
VENDOR_SECURITY_PATCH := 2026-06-05

# Inherit from xiaomi sm4450-common
include device/xiaomi/sm4450-common/BoardConfigCommon.mk

# Include the proprietary files BoardConfig.
include vendor/xiaomi/flame/BoardConfigVendor.mk
