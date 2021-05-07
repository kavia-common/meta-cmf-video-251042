SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/xr_atomic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xr-atomic"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/xr_atomic;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=xr-atomic"

inherit coverity

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"
