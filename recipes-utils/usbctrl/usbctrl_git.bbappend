SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/libusbctrl/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=generic"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/libusbctrl;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=generic"

SRCREV_generic = ""
SRCREV = "${AUTOREV}"
