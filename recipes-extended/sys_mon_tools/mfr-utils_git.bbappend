SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/sys_mon_tools/${SYSMONTOOL_NAME}/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=mfr-utils"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/sys_mon_tools/mfr_utils;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=mfr-utils"

SRCREV_mfr-utils = ""
SRCREV = "${AUTOREV}"
