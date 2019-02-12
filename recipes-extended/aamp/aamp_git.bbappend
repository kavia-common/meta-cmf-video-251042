SRC_URI_remove = "${CMF_GIT_ROOT}/rdk/components/generic/aamp;protocol=https;branch=master"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/aamp;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH};name=aamp"

PV = "${RDK_RELEASE}"
SRCREV_aamp = "${AUTOREV}"
SRCREV_FORMAT = "aamp"

DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' systemd', '', d)}"
LDFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' -lsystemd', '', d)}"
