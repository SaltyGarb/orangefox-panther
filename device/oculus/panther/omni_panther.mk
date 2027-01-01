# Product definition — OrangeFox for Quest 3S (panther)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

PRODUCT_NAME := omni_panther
PRODUCT_DEVICE := panther
PRODUCT_MODEL := Meta Quest 3S
PRODUCT_MANUFACTURER := Oculus
PRODUCT_BRAND := oculus
PRODUCT_CHARACTERISTICS := nosdcard

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/init.recovery.panther.rc:root/init.recovery.panther.rc \
    $(LOCAL_PATH)/recovery/root/system/etc/recovery.fstab:recovery/root/system/etc/recovery.fstab \
    $(LOCAL_PATH)/recovery/root/vendor/etc/init/hw/init.panther.rc:recovery/root/vendor/etc/init/hw/init.panther.rc

PRODUCT_PACKAGES += \
    twrp \
    adbd \
    e2fsdroid \
    fsck.f2fs \
    fsck.erofs
