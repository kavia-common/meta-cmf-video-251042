SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/xraudio/opus;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xraudio-opus"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/xraudio-opus;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=xraudio-opus"

inherit coverity

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"
