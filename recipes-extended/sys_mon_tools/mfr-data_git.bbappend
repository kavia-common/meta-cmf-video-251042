SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/sys_mon_tools/${SYSMONTOOL_NAME}/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=mfr-data"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/sys_mon_tools/mfr_data;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=mfr-data"

SRCREV_mfr-data = ""
SRCREV = "${AUTOREV}"
