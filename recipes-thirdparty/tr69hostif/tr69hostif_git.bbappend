inherit coverity

DEPENDS_append_hybrid = " netsrvmgr"
RDEPENDS_${PN}_append_hybrid += " netsrvmgr"

EXTRA_OECONF += " --enable-ble-tile-profile"
DEPENDS_append += " ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth',' bluetooth-leappmgr', '',d)}"
RDEPENDS_${PN}_append  += " ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth',' bluetooth-leappmgr', '',d)}"
