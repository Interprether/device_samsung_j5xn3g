# CABL
PRODUCT_PROPERTY_OVERRIDES += \
	ro.qualcomm.cabl=2

# RAM
PRODUCT_PROPERTY_OVERRIDES += \
	ro.config.zram=false

# Use the RIL wrapper to force config_radio_access_family fallback
PRODUCT_SYSTEM_PROPERTIES += \
    rild.libpath=/vendor/lib/ril-wrapper.so
