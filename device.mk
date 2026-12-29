LOCAL_PATH := device/samsung/j5xn3g

# System properties (first-wins: keep above inherit-product)
-include $(LOCAL_PATH)/system_prop.mk

# MSM8916 QMAP/WDA config at pre-Treble /system/etc/data/ path expected by SM-J510H libsec-ril.so
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/data/netmgr_config.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/data/netmgr_config.xml \
    $(LOCAL_PATH)/configs/data/netmgr_config.xml:$(TARGET_COPY_OUT_VENDOR)/etc/data/netmgr_config.xml \
    $(LOCAL_PATH)/configs/data/dsi_config.xml:$(TARGET_COPY_OUT_VENDOR)/etc/data/dsi_config.xml

# Inherit from vendor
$(call inherit-product-if-exists, vendor/samsung/j5xn3g/j5xn3g-vendor.mk)

# Inherit from common
$(call inherit-product, device/samsung/j5x-common/device-common.mk)

# Device overlay (last-wins: keep below inherit-product to override msm8916-common vendor.xml)
PRODUCT_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay
