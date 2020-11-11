RDEPENDS_${PN} += "\
                lighttpd-module-alias \
		"

do_install_append () {
	#Enable mod_alias in configuration.
	sed -i -e '/^#.*mod_alias/s/^./ /' ${D}${sysconfdir}/lighttpd/lighttpd.conf
}
