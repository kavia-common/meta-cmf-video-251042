DEPENDS += " glib-2.0 jansson nopoll"

DEPENDS_append_hybrid = " virtual/mfrlib"
RDEPENDS_${PN}_append_hybrid = " virtual/mfrlib"

INCLUDE_DIRS += " -I${STAGING_INCDIR}/nopoll \
"

LDFLAGS += " -lnopoll -lgio-2.0 -lgobject-2.0 -ljansson -lssl -lcrypto -lcurl -lyajl"

CFLAGS_append = " -DNO_RF4CE "

do_install_append() {
    # Install header files
    install -d ${D}${includedir}/rdk/iarmmgrs/vrexmgr
    install -m 0644 ${S}/vrexmgr/include/*.h ${D}${includedir}/rdk/iarmmgrs/vrexmgr
}
