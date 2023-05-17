FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"
SRC_URI_append = " \
         file://apparmor_parse.sh \
         file://default \
         file://generic_profiles/ \
         file://apparmor_generic_profile \
         "

do_install_append () {
    # Our startup/init script
    install -d ${D}${sysconfdir}/apparmor/caps
    install -m 0555 ${WORKDIR}/apparmor_parse.sh ${D}${sysconfdir}/apparmor/
    install -m 0555 ${WORKDIR}/default ${D}${sysconfdir}/apparmor/caps/
    if [ ! -d ${D}/etc/apparmor.d/ ]; then
           mkdir ${D}/etc/apparmor.d/
    fi
    #installing apparmor default profile and any other generic profiles
    if [ ! -z "$(ls -A ${WORKDIR}/generic_profiles)" ]; then
           install -m 0555 ${WORKDIR}/generic_profiles/* ${D}${sysconfdir}/apparmor.d/
    fi
    cat ${WORKDIR}/apparmor_generic_profile >> ${D}${sysconfdir}/apparmor/apparmor_defaults
}

FILES_${PN}-optimized = "${sysconfdir}/apparmor/parser.conf \
                         ${sysconfdir}/apparmor/subdomain.conf \
                         ${sysconfdir}/init.d/apparmor \
                         ${base_libdir}/apparmor/functions \
                         ${base_libdir}/apparmor/rc.apparmor.functions \
                         ${bindir}/aa-enabled \
                         ${bindir}/aa-exec"

