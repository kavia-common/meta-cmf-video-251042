SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/xr-speech-router/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xr-speech-router"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/xr-speech-router;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=xr-speech-router"

inherit coverity

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"

CFLAGS_remove = "-Werror"

ENABLE_HTTP_SUPPORT   = "0"
ENABLE_WS_SUPPORT     = "0"
XRAUDIO_RESOURCE_MGMT = "0"
