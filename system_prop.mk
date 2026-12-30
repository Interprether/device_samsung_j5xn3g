# CABL
PRODUCT_PROPERTY_OVERRIDES += \
    ro.qualcomm.cabl=2

# RIL wrapper & 3G-only (GSM/WCDMA) telephony defaults
PRODUCT_PROPERTY_OVERRIDES += \
    ro.telephony.default_network=0 \
    telephony.lteOnGsmDevice=0 \
    persist.sys.ssr.restart_level=RELATED

# RIL (dual-SIM)
PRODUCT_PROPERTY_OVERRIDES += \
    rild.libpath2=/vendor/lib/libsec-ril-dsds.so \
    persist.radio.multisim.config=dsds \
    ro.telephony.ril.config=simactivation \
    ro.multisim.simslot.count=2 \
    ro.multisim.audio_follow_default_sim=false \
    persist.radio.poweron_opt=0
