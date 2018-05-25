SRC_URI_remove = "${RDK_CPC_ROOT_GIT}/aamp/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/components/generic/aamp;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"

inherit coverity

DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' systemd', '', d)}"
LDFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' -lsystemd', '', d)}"
