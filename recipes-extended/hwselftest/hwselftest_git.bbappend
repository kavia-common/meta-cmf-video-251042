SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/hwselftest/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=hwselftest"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/hwselftest;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=hwselftest"

SRCREV_hwselftest = ""
SRCREV = "${AUTOREV}"

RDEPENDS_${PN}_remove = "jquery"
