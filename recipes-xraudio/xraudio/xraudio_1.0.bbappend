SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/xraudio/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xraudio"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/xraudio;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=xraudio"

inherit coverity

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"

DEPENDS_append = " ctrlm-xraudio-hal jansson"
LDFLAGS=" -ljansson"

XRAUDIO_KWD_COMPONENT = ""
XRAUDIO_DECODE_ADPCM  = "1"
XRAUDIO_DECODE_OPUS   = "1"
XRAUDIO_RESOURCE_MGMT = "0"
