FILESEXTRAPATHS_prepend := "${THISDIR}/files:"
SRC_URI += "file://community_defaults.json"
inherit coverity

DEPENDS_append_hybrid = " netsrvmgr"
RDEPENDS_${PN}_append_hybrid += " netsrvmgr"

EXTRA_OECONF += " --enable-ble-tile-profile"
DEPENDS_append += " ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth',' bluetooth-leappmgr', '',d)}"
RDEPENDS_${PN}_append  += " ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth',' bluetooth-leappmgr', '',d)}"

DEPENDS_remove_ipclient = "storagemanager"
DEPENDS_remove_ipclient = "tr69agent-headers"

CPPFLAGS_remove_ipclient = "-DMEDIA_CLIENT"

PACKAGECONFIG_remove_ipclient = "sdcard"

do_install_append () {
   install -m 0755 ${WORKDIR}/community_defaults.json  ${D}${sysconfdir}/partners_defaults.json
}
