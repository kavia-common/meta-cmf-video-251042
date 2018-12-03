SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/mediaframework/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=rmfgeneric"
SRC_URI += "${CMF_GIT_ROOT}/components/generic/mediaframework;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=rmfgeneric"

SRCREV_rmfgeneric = ""
SRCREV = "${AUTOREV}"

DEPENDS_remove = "base64"
DEPENDS += "trower-base64"
