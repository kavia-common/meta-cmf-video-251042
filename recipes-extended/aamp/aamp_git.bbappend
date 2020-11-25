# bb file in meta-rdk-video points to CMF repository
AAMP_RELEASE_TAG_NAME = "${RDK_GIT_BRANCH}"

SRCREV_aamp = "${AUTOREV}"

DEPENDS += "iarmbus"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' systemd', '', d)}"
LDFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' -lsystemd', '', d)}"

inherit coverity

do_install_prepend() {
    install -d ${S}/../build
    install -m 0755 ${B}/aamp-cli ${S}/../build
}
