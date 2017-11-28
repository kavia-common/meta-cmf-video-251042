SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/diagnostics/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/diagnostics;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"

RDEPENDS_${PN}_remove = "jquery"
