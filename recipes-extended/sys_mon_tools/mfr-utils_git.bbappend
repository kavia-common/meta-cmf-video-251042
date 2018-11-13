SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/sys_mon_tools/${SYSMONTOOL_NAME}/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=mfr-utils"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/sys_mon_tools/mfr_utils;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=mfr-utils"

SRCREV_mfr-utils = ""
SRCREV = "${AUTOREV}"
