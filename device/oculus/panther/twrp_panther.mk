# Product definition — OrangeFox for Quest 3S (panther)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

PRODUCT_NAME := twrp_panther
PRODUCT_DEVICE := panther
PRODUCT_MODEL := Meta Quest 3S
PRODUCT_MANUFACTURER := Oculus
PRODUCT_BRAND := oculus
PRODUCT_CHARACTERISTICS := nosdcard

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/kernel:kernel \
    $(LOCAL_PATH)/recovery/root/init.recovery.panther.rc:root/init.recovery.panther.rc \
    $(LOCAL_PATH)/recovery/root/system/etc/prop.default:root/prop.default \
    $(LOCAL_PATH)/recovery/root/system/etc/init/hw/init.rc:root/system/etc/init/hw/init.rc \
    $(LOCAL_PATH)/recovery/root/init.recovery.usb.rc:root/init.recovery.usb.rc \
    $(LOCAL_PATH)/recovery/root/first_stage_ramdisk/fstab.panther:root/first_stage_ramdisk/fstab.panther

# Use Quest stock USB/init handling (no AOSP android_usb default)
TW_EXCLUDE_DEFAULT_USB_INIT := true

# init.rc imports /init.recovery.logd.rc unconditionally
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true

PRODUCT_PACKAGES += \
    logd.recovery \
    recovery \
    adbd.recovery \
    init.recovery.logd.rc \
    init.recovery.mksh.rc \
    ld.config.recovery.txt \
    e2fsdroid \
    fsck.f2fs \
    fsck.erofs
