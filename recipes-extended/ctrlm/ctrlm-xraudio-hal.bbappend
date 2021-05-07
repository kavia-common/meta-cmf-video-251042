SRC_URI_remove  = "${RDK_GENERIC_ROOT_GIT}/xraudio/hal_ctrlm;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=ctrlm-xraudio-hal"
SRC_URI  += "${CMF_GIT_ROOT}/rdk/components/generic/xraudio-hal_ctrlm;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=ctrlm-xraudio-hal"

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"
