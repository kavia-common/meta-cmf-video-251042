SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/xr-voice-sdk/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xr-voice-sdk"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/xr-voice-sdk;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=xr-voice-sdk"

inherit coverity

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"
