SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/hdmicec/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=hdmicec"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/hdmicec;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=hdmicec"

SRCREV_hdmicec = ""
SRCREV = "${AUTOREV}"
