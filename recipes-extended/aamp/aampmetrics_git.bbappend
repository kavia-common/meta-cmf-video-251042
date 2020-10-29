SRC_URI_remove = "${CMF_GIT_ROOT}/rdk/components/generic/aampmetrics;protocol=${CMF_GIT_PROTOCOL};branch=${AAMP_METRICS_RELEASE_TAG_NAME};nobranch=1"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/aampmetrics;protocol=${CMF_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};nobranch=1"

PV = "${RDK_RELEASE}"
SRCREV_aampmetrics = "${AUTOREV}"
SRCREV_FORMAT = "aampmetrics"
