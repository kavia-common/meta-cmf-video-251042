SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/netsrvmgr/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=netsrvmgr"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/netsrvmgr;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=netsrvmgr"

SRCREV_netsrvmgr = ""
SRCREV = "${AUTOREV}"

DEPENDS_remove = "authservice"
DEPENDS_remove = "nlmonitor"

PACKAGECONFIG[lostfound] = ""

EXTRA_OECONF_remove = "--enable-nlmonitor"
