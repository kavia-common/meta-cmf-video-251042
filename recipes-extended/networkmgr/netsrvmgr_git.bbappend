SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/netsrvmgr/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=netsrvmgr"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/netsrvmgr;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=netsrvmgr"

SRCREV_netsrvmgr = ""
SRCREV = "${AUTOREV}"

DEPENDS_remove = "authservice"

PACKAGECONFIG[lostfound] = ""
PACKAGECONFIG_remove = "breakpad"
