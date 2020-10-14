SRC_URI = "${STARBOARD_SRC_URI};protocol=${STARBOARD_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH}"

PV = "${RDK_RELEASE}"
SRCREV_cobaltplugin = "${AUTOREV}"
SRCREV_FORMAT = "cobaltplugin"

inherit coverity
