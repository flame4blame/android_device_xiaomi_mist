#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/mist

# Display
TARGET_SCREEN_DENSITY := 440

# Init Boot
AB_OTA_PARTITIONS += init_boot
BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_INIT_ARGS += --header_version $(BOARD_INIT_BOOT_HEADER_VERSION)

# Kernel
BOARD_BOOTCONFIG += \
    androidboot.hypervisor.protected_vm.supported=true

# Partitions
BOARD_DTBOIMG_PARTITION_SIZE := 25165824
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 8388608
BOARD_SUPER_PARTITION_SIZE := 10200547328

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Recovery
TARGET_RECOVERY_FSTAB := device/xiaomi/sm4450-common/rootdir/etc/fstab_init_boot.default

# VINTF
ODM_MANIFEST_SKUS := \
	hcesim_dsds hcesim_ssss \
	hcesimese_dsds hcesimese_ssss \
	nonfc_dsds nonfc_ssss

$(foreach sku,$(ODM_MANIFEST_SKUS), \
    $(eval ODM_MANIFEST_$(call to-upper,$(sku))_FILES := \
        $(DEVICE_PATH)/vintf/manifest_$(sku).xml))

# Vendor security patch
VENDOR_SECURITY_PATCH := 2026-05-05

# Inherit from xiaomi sm4450-common
include device/xiaomi/sm4450-common/BoardConfigCommon.mk

# Include the proprietary files BoardConfig.
include vendor/xiaomi/mist/BoardConfigVendor.mk
