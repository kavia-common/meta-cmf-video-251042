FILESEXTRAPATHS_prepend := "${THISDIR}/files:"
SRC_URI += "file://ltp_executor.sh "

do_install_append () {

    if ${@bb.utils.contains('DISTRO_FEATURES', 'enable_kernel_testing', 'true', 'false', d)}; then
        install -m 755 ${WORKDIR}/ltp_executor.sh ${D}${prefix}/
    fi
}

FILES_${PN} = "${@bb.utils.contains('DISTRO_FEATURES', 'enable_kernel_testing', \
'${prefix}/IDcheck.sh ${prefix}/bin/ltp-pan \
${prefix}/runltp ${prefix}/ver_linux ${prefix}/Version ${prefix}/ltp_executor.sh \
${prefix}/runtest/input ${prefix}/runtest/ipc \
${prefix}/scenario_groups/* ${prefix}/testcases/bin/input* \
${prefix}/testcases/bin/pipeio* ${prefix}/testcases/bin/sem* \
${prefix}/testscripts/* ${prefix}/testcases/data/nm01/lib.a ${prefix}/lib/libmem.a', \
\
'${prefix}/* ${prefix}/runtest/* ${prefix}/scenario_groups/* ${prefix}/testcases/bin/* ${prefix}/testcases/bin/*/bin/* ${prefix}/testscripts/* \
${prefix}/testcases/open_posix_testsuite/* ${prefix}/testcases/open_posix_testsuite/conformance/* ${prefix}/testcases/open_posix_testsuite/Documentation/* \
${prefix}/testcases/open_posix_testsuite/functional/* ${prefix}/testcases/open_posix_testsuite/include/* ${prefix}/testcases/open_posix_testsuite/scripts/* \
${prefix}/testcases/open_posix_testsuite/stress/* ${prefix}/testcases/open_posix_testsuite/tools/*' \
\
, d)}"


RDEPENDS_${PN}_remove = "\
        cronie \
        gdb \
   "
