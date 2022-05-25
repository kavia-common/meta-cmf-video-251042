PACKAGECONFIG_remove = "tee"

inherit coverity

RDEPENDS_${PN}_remove_ipclient = "${VIRTUAL-RUNTIME_dtcpmgr}"

PACKAGECONFIG_remove_ipclient = "dtcpdec"
PACKAGECONFIG_remove_ipclient = "dtcpenc"

DEPENDS_remove_ipclient = "rmfgeneric"
