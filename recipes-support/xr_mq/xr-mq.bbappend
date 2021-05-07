SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/xr_mq;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xr-mq"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/xr_mq;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=xr-mq"

inherit coverity

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"
