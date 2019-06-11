PV = "${RDK_RELEASE}"
SRCREV_aamp = "${AUTOREV}"
SRCREV_FORMAT = "aamp"

DEPENDS += "iarmbus"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' systemd', '', d)}"
LDFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' -lsystemd', '', d)}"

inherit coverity
