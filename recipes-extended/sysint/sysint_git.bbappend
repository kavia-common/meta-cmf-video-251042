SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/sysint/generic;module=.;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=sysintgeneric"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/opensource/sysint;module=.;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=sysintgeneric"

SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/sysint/devices/${SYSINT_DEVICE};module=.;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/device;name=sysintdevice"
SRC_URI += "${CMF_GIT_ROOT}/rdk/devices/intel-x86-pc/emulator/sysint;module=.;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git/device;name=sysintdevice"

do_install_append() {
   install -d ${D}/home/root/authService
   install -m 0755 ${S}/../lib/rdk/insertPartnerId.sh ${D}${base_libdir}/rdk
}

FILES_${PN} += "/home/root/authService/"
