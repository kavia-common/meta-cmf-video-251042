FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://p_dummy_auth.conf"
SRC_URI += "file://usb-media-mount.conf"

do_install_append () {
	install -m 0644 ${WORKDIR}/p_dummy_auth.conf ${D}${sysconfdir}/lighttpd.d/
    install -m 0644 ${WORKDIR}/usb-media-mount.conf ${D}${sysconfdir}/lighttpd.d/
}

FILES_${PN} += "${sysconfdir}/lighttpd.d/p_dummy_auth.conf"
FILES_${PN} += "${sysconfdir}/lighttpd.d/usb-media-mount.conf"
