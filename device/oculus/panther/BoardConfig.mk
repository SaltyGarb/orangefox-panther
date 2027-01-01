# BoardConfig.mk — OrangeFox for Meta Quest 3S (panther)
# All values derived from the physical device:
#   build 4183210031400610 / Android 14 (UP1A.231005.007.A1) / VNDK 34
#   kernel 5.10.252-ge3ce31dc3774 / SM8550 anorak
#   boot_a header v4, boot-a / vendor_boot-a architecture

TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a

TARGET_BOARD_PLATFORM := anorak
TARGET_BOARD_PLATFORM_GPU := qcom-adreno740
TARGET_BOOTLOADER_BOARD_NAME := panther
TARGET_DEVICE := panther

# Boot image: recovery-as-boot (kernel in boot_a, DTB + vendor ramdisk in vendor_boot_a)
BOARD_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_CMDLINE :=
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_OFFSET := 0x000740e0
BOARD_KERNEL_IMAGE_NAME := Image
BOARD_RAMDISK_OFFSET := 0x00000630
BOARD_TAGS_OFFSET := 0x00000100
BOARD_DTB_OFFSET := 0x01f00000
BOARD_MKBOOTIMG_ARGS := --header_version 4 --kernel_offset 0x000740e0 --ramdisk_offset 0x00000630 --tags_offset 0x00000100

# Recovery ramdisk-only? No: panther has no dedicated recovery partition.
# OrangeFox recovery.img goes to boot_a; vendor_boot_a stays stock.
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := false
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 100663296   # 96 MiB (boot_a)
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 100663296  # 96 MiB (vendor_boot_a, stock)
BOARD_USES_RECOVERY_AS_BOOT := true

# Dynamic partitions (super), slot _a
BOARD_SUPER_PARTITION_SIZE := 9663676416
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := \
    system system_ext product vendor vendor_dlkm odm odm_dlkm
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 9663463424

# A/B + Virtual A/B
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS := \
    boot vendor_boot dtbo vbmeta vbmeta_system \
    system system_ext product vendor vendor_dlkm odm odm_dlkm

# FBE / metadata encryption (exact from first_stage_ramdisk/fstab.panther)
BOARD_USES_METADATA_PARTITION := true
TW_USE_MODEL_HARDWARE_ID_FOR_DEVICE_ID := true
TWRPMB_PARTITION_NAME := rpmb

# Display (Quest 3S: 2x 1832x1920 per eye, panel via msm_drm.ko from vendor_boot)
TARGET_SCREEN_WIDTH := 1832
TARGET_SCREEN_HEIGHT := 1920
TW_FRAMERATE := 90
TW_THEME := portrait_hdpi
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TW_NO_SCREEN_BLANK := true
TW_MAX_BRIGHTNESS := 127

# Recovery fstab is at $(TARGET_DEVICE_DIR)/recovery.fstab (AOSP default)
# Encryption / decryption: AIDL KeyMint (Android 14 / VNDK 34)
OF_DEFAULT_KEYMASTER_VERSION := 4.1
TW_FORCE_KEYMASTER_VER := true
TW_INCLUDE_FBE := true
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_LIBRESETPROP := true
TW_INCLUDE_NTFS_3G := true
TW_INCLUDE_EXFAT := true
TW_INCLUDE_BTRFS := true
TW_INCLUDE_LPTOOLS := true
TW_INCLUDE_PYTHON := true

# ADB / USB (from prop.default: VID 2833, ADB PID 0086, fastboot PID 0081)
TW_ADB_ROOT := true
TW_NO_USB_STORAGE := true
TARGET_USES_MKE2FS := true
BOARD_USES_UFS := true

# SePolicy: recovery/root/sepolicy is auto-copied into the ramdisk by AOSP.
# Build flags
ALLOW_MISSING_DEPENDENCIES := true
