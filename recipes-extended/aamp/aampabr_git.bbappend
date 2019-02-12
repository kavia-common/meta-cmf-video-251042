SRC_URI_remove = "${CMF_GIT_ROOT}/rdk/components/generic/aampabr;protocol=https;branch=master"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/aampabr;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH};name=aampabr"

PV = "${RDK_RELEASE}"
SRCREV_aampabr = "${AUTOREV}"
SRCREV_FORMAT = "aampabr"
