SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/mediaframework/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=rmfgeneric"
SRC_URI += "git://code.rdkcentral.com/r/components/generic/mediaframework;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=rmfgeneric"

SRCREV_rmfgeneric = ""
SRCREV = "${AUTOREV}"

DEPENDS_remove = "base64"
DEPENDS += "trower-base64"
