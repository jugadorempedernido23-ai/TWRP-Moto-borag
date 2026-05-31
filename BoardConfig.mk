#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#

DEVICE_PATH := device/motorola/borag

# For building with minimal TWRP manifest
ALLOW_MISSING_DEPENDENCIES := true

# CPU/Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic

# CPU / Platform details
TARGET_BOARD_PLATFORM := mt6765
TARGET_BOARD_PLATFORM_GPU := mali-t880
TARGET_BOARD_SUFFIX := _mt6765

# Kernel configurations
BOARD_KERNEL_CMDLINE := bootconfig androidboot.selinux=permissive androidboot.force_normal_boot=1 androidboot.hardware=mt6765
BOARD_KERNEL_BASE := 0x40078000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x07c08000
BOARD_KERNEL_TAGS_OFFSET := 0x0bc08000
BOARD_BOOT_HEADER_VERSION := 2

# Headers and compilation flags
BOARD_MKBOOTIMG_ARGS := --kernel_offset $(BOARD_KERNEL_OFFSET) --ramdisk_offset $(BOARD_RAMDISK_OFFSET) --tags_offset $(BOARD_KERNEL_TAGS_OFFSET) --header_version $(BOARD_BOOT_HEADER_VERSION)

# Kernel - Prebuilt
BOARD_PREBUILT_DTBIMAGE_DIR := $(DEVICE_PATH)/prebuilt
# If they have the prebuilt kernel/DTB, we point to it:
# TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
# BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img
# BOARD_PREBUILT_DTBIMAGE := $(DEVICE_PATH)/prebuilt/dtb.img

# Partitions
BOARD_FLASH_BLOCK_SIZE := 131072 # (128K)
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864 # 64MB
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864 # 64MB
BOARD_HAS_NO_REAL_SDCARD := true

# System/Dynamic Partitions
BOARD_SUPER_PARTITION_SIZE := 9126805504 # Standard for Motorola super partition, or we can use generic size
BOARD_SUPER_PARTITION_GROUPS := motorola_dynamic_partitions
BOARD_MOTOROLA_DYNAMIC_PARTITIONS_SIZE := 9122611200
BOARD_MOTOROLA_DYNAMIC_PARTITIONS_PARTITION_LIST := system vendor product odm

# Platform/System/Storage Type
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# TWRP Specific configurations
TW_THEME := portrait_hdpi
DEVICE_RESOLUTION := 720x1600
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 150

# Features
TW_EXTRA_LANGUAGES := true
TW_INCLUDE_NTFS_3G := true
TW_USE_TOOLBOX := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_EXCLUDE_APEX := true
TW_EXCLUDE_DEFAULT_USB_INIT := false
TW_PREPARE_DATA_MEDIA_EARLY := true
TW_USE_EXTERNAL_STORAGE := true

# Encryption/Decryption support
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
BOARD_USES_METADATA_PARTITION := true

# Log options
TW_RECOVERY_ADDITIONAL_LINKS := \
    /sbin/e2fsck:/system/bin/e2fsck \
    /sbin/mke2fs:/system/bin/mke2fs
