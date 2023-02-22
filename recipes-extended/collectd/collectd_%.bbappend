FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += " \
        file://collectd-rdk.conf \
        file://collectd-exec.sh \
       "
DEPENDS_remove = "rrdtool"

RDEPENDS_${PN} += " bash"
CFLAGS_append_dunfell = "  -Wno-error=vla-larger-than= "

do_install_append(){
	install -D -m 0644 ${WORKDIR}/collectd-rdk.conf ${D}${sysconfdir}/collectd.conf
        install -D -m 755 ${WORKDIR}/collectd-exec.sh  ${D}${base_libdir}/rdk/collectd-exec.sh
}

FILES_${PN} += "${sysconfdir}/collectd.conf"
FILES_${PN} += "${base_libdir}/rdk/collectd-exec.sh"
