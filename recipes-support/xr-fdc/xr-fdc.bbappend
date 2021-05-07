SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/xr-fdc/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xr-fdc"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/xr-fdc;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=xr-fdc"

inherit coverity

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"
