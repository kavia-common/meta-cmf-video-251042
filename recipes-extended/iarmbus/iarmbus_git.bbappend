SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/iarmbus/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=iarmbus"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/iarmbus;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=iarmbus"

SRCREV_iarmbus = ""
SRCREV = "${AUTOREV}"
