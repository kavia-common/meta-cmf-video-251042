FILESEXTRAPATHS_prepend := "${THISDIR}/files:"
SRC_URI += "file://0002-Makefile.am-remove-ioperm-ptrace-tests.patch"

PACKAGECONFIG += " perl"

do_compile_append () {
    sed -i -e 's/cpp \-dM/${HOST_PREFIX}gcc \-dM/' ${B}/tests/regression/apparmor/Makefile
    oe_runmake -C ${B}/tests/regression/apparmor
    oe_runmake -C ${B}/libraries/libapparmor
}

do_install_append () {
    t=${D}/${PTEST_PATH}/testsuite
    install -d ${t}
    install -d ${t}/tests/regression/apparmor
    rm -rf ${B}/tests/regression/apparmor/*.c
    cp -rf ${B}/tests/regression/apparmor ${t}/tests/regression

    cp ${B}/parser/apparmor_parser ${t}/parser
    cp ${B}/parser/frob_slack_rc ${t}/parser

    install -d ${t}/libraries/libapparmor
    rm -rf ${B}/libraries/libapparmor/src/.libs
    cp -rf ${B}/libraries/libapparmor ${t}/libraries

    install -d ${t}/common
    cp -rf ${B}/common ${t}

    install -d ${t}/binutils
    cp -rf ${B}/binutils ${t}
}

RDEPENDS_${PN}_append_dunfell = " bash "
PRIVATE_LIBS_${PN}_append = "libapparmor.so.1"
