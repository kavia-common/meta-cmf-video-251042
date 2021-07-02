inherit coverity

DEPENDS_append_hybrid = " netsrvmgr"
RDEPENDS_${PN}_append_hybrid += " netsrvmgr"

EXTRA_OECONF += " --enable-ble-tile-profile"
DEPENDS_append += " ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth',' bluetooth-leappmgr', '',d)}"
RDEPENDS_${PN}_append  += " ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth',' bluetooth-leappmgr', '',d)}"

DEPENDS_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'ipclient', 'storagemanager', '', d)}"
DEPENDS_remove_client = "${@bb.utils.contains('DISTRO_FEATURES', 'ipclient', 'tr69agent-headers', '',d)}"

CPPFLAGS_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'ipclient', '-DMEDIA_CLIENT', '', d)}"

PACKAGECONFIG_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'ipclient','sdcard', '',d)}"
