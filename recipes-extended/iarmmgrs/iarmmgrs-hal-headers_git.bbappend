SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/iarmmgrs/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/iarmmgrs;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=iarmmgrsheaders"

SRCREV_iarmmgrsheaders = "${AUTOREV}"
SRCREV_FORMAT = "iarmmgrsheaders"

do_install_append() {
    install -m 0644 ${S}/vrexmgr/include/vrexMgr.h ${D}${includedir}/rdk/iarmmgrs-hal
    install -m 0644 ${S}/receiver/include/receiverMgr.h ${D}${includedir}/rdk/iarmmgrs-hal
}
