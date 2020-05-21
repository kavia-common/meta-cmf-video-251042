SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/iarmmgrs/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=iarmmgrs"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/iarmmgrs;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=iarmmgrs"

SRCREV_iarmmgrs = ""
SRCREV = "${AUTOREV}"

DEPENDS += " glib-2.0 jansson openssl nopoll"

DEPENDS_append_hybrid = " virtual/mfrlib"
RDEPENDS_${PN}_append_hybrid = " virtual/mfrlib"

INCLUDE_DIRS += " -I${S}/vrexmgr/include \
                  -I${S}/ipMgr/include \
                  -I=${includedir} \
                  -I${STAGING_INCDIR}/nopoll \
                "

LDFLAGS += " -lpthread -lglib-2.0 -lnopoll -lgio-2.0 -lgobject-2.0 -ljansson -lssl -lcrypto -lcurl -lyajl"

CFLAGS_append = " -DNO_RF4CE "

do_install_append() {
    # Install header files
    install -d ${D}${includedir}/rdk/iarmmgrs/vrexmgr
    install -m 0644 ${S}/vrexmgr/include/*.h ${D}${includedir}/rdk/iarmmgrs/vrexmgr
}
