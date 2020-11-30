DEPENDS = "libcap wdmp-c rfc"
LDFLAGS += "-lwdmp-c -lrfcapi"
CFLAGS_append = " -I${STAGING_INCDIR}/wdmp-c "

CFLAGS_append += " -D_RDK_VIDEO_PRIV_CAPS_ "
