PACKAGECONFIG_remove = "tee"

inherit coverity

RDEPENDS_${PN}_remove_ipclient = "${VIRTUAL-RUNTIME_dtcpmgr}"

PACKAGECONFIG_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'ipclient', 'dtcpdec dtcpenc', '', d)}"

DEPENDS_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'ipclient', 'rmfgeneric', '', d)} "
