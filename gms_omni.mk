# OneirAeon GMS Omni + Google App (Circle to Search)

$(call inherit-product, vendor/gms/gms_core.mk)

PRODUCT_PACKAGES += \
    CalendarGooglePrebuilt \
    GoogleContacts \
    GoogleDialer \
    LatinIMEGooglePrebuilt \
    SpeechServicesByGoogle \
    Velvet \
    VelvetOverlay

PRODUCT_COPY_FILES += \
    vendor/gms/proprietary/product/etc/permissions/privapp-permissions-google-omni.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-google-omni.xml \
    vendor/gms/proprietary/product/etc/sysconfig/google_contextual_search.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/google_contextual_search.xml
