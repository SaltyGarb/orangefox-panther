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
    $(LOCAL_PATH)/recovery/root/init.recovery.panther.rc:root/init.recovery.panther.rc

PRODUCT_PACKAGES += \
    recovery \
    adbd.recovery \
    init.recovery.logd.rc \
    init.recovery.mksh.rc \
    ld.config.recovery.txt \
    e2fsdroid \
    fsck.f2fs \
    fsck.erofs
