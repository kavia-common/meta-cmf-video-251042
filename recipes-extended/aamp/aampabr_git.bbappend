SRC_URI_remove = "${CMF_GIT_ROOT}/rdk/components/generic/aampabr;protocol=${CMF_GIT_PROTOCOL};branch=${AAMP_ABR_RELEASE_TAG_NAME};nobranch=1"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/aampabr;protocol=${CMF_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};nobranch=1"

PV = "${RDK_RELEASE}"
SRCREV_aampabr = "${AUTOREV}"
SRCREV_FORMAT = "aampabr"

inherit coverity
