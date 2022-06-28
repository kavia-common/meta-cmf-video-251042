inherit coverity

do_install_append() {
    install -d ${D}${libdir}
    install -m 0755 ${B}/rdk-tv/*.so ${D}${libdir}/
}
