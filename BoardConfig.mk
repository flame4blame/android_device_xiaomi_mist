#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/breeze

# Display
TARGET_SCREEN_DENSITY := 440

# Partitions
BOARD_DTBOIMG_PARTITION_SIZE := 24117248
BOARD_SUPER_PARTITION_SIZE := 6979321856

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Recovery
TARGET_RECOVERY_FSTAB := device/xiaomi/sm4450-common/rootdir/etc/fstab.default

# VINTF
DEVICE_MANIFEST_RAVELIN_FILES += device/xiaomi/sm4450-common/vintf/manifest_dsds.xml

# Vendor security patch
VENDOR_SECURITY_PATCH := 2026-02-01

# Inherit from xiaomi sm4450-common
include device/xiaomi/sm4450-common/BoardConfigCommon.mk

# Include the proprietary files BoardConfig.
include vendor/xiaomi/breeze/BoardConfigVendor.mk
