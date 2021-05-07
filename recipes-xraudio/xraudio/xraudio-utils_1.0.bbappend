SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/xraudio/utils;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xraudio-utils"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/xraudio-utils;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=xraudio-utils"

inherit coverity

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"
