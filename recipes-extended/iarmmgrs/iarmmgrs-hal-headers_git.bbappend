SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/iarmmgrs/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/iarmmgrs;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"

do_install_append() {
    install -m 0644 ${S}/vrexmgr/include/vrexMgr.h ${D}${includedir}/rdk/iarmmgrs-hal
}
