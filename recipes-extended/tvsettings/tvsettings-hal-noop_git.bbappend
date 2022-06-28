inherit coverity

DEPENDS += "iarmmgrs-hal-headers iarmbus"

CFLAGS_append = " \
    -I${STAGING_DIR_TARGET}${includedir}/rdk/iarmmgrs-hal/ \
    -I${STAGING_DIR_TARGET}${includedir}/rdk/iarmbus/ \
    "
