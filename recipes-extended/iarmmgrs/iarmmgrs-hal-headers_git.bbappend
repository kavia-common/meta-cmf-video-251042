SRCREV_iarmmgrsheaders = "${AUTOREV}"
SRCREV_FORMAT = "iarmmgrsheaders"

do_install_append() {
    install -m 0644 ${S}/vrexmgr/include/vrexMgr.h ${D}${includedir}/rdk/iarmmgrs-hal
    install -m 0644 ${S}/receiver/include/receiverMgr.h ${D}${includedir}/rdk/iarmmgrs-hal
}
