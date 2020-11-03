SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/diagnostics/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/diagnostics;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

DEPENDS += "net-snmp"
RDEPENDS_${PN} += "net-snmp"

RDEPENDS_${PN}_remove = "jquery"
