SRC_URI_remove = "git://github.com/rdkcentral/RDKShell;branch=master"
SRC_URI += "${CMF_GITHUB_ROOT}/RDKShell;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_MASTER_BRANCH}"

SRCREV = "${AUTOREV}"

DEPENDS += "libpng"

inherit coverity

do_install_append() {
   install -d ${D}/home/root
   install -m 0755 ${S}/tests/testRdkShellCI.sh ${D}/home/root
}

FILES_${PN} += "/home/root/testRdkShellCI.sh"
