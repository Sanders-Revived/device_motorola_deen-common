# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/motorola/deen

# Inherit from msm8953-common
include device/motorola/msm8953-common/BoardConfigCommon.mk

# Assertions
TARGET_OTA_ASSERT_DEVICE := deen,deen_sprout

# A/B updater
AB_OTA_UPDATER := true

AB_OTA_PARTITIONS += \
    boot \
    system \
    vendor

# Display
TARGET_SCREEN_DENSITY := 300

# Kernel
BOARD_BOOT_HEADER_VERSION := 1
BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb
BOARD_KERNEL_OFFSET := 0x00008000
TARGET_KERNEL_CONFIG := deen_defconfig

# NFC
NXP_CHIP_TYPE := PN553
BOARD_NFC_CHIPSET := pn553

# Partitions - Sizes (A/B, non-dynamic)
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864  # 64 MB
BOARD_FLASH_BLOCK_SIZE := 131072
BOARD_USERDATAIMAGE_PARTITION_SIZE := 55104748544
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 2684354560  # 2560 MB
BOARD_VENDORIMAGE_PARTITION_SIZE := 536870912  # 512 MB

# Metadata
BOARD_USES_METADATA_PARTITION := true

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/properties/product.prop
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/properties/system.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/properties/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Recovery
BOARD_USES_RECOVERY_AS_BOOT := true
TARGET_NO_RECOVERY := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.qcom

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/configs/vintf/manifest.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += $(DEVICE_PATH)/configs/vintf/framework_compatibility_matrix.xml

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Verified Boot
BOARD_AVB_ENABLE := false

include vendor/motorola/deen/BoardConfigVendor.mk
