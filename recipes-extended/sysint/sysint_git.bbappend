FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/sysint/generic;module=.;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=sysintgeneric"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/opensource/sysint;module=.;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=sysintgeneric"

SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/sysint/devices/${SYSINT_DEVICE};module=.;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/device;name=sysintdevice"
SRC_URI += "${CMF_GIT_ROOT}/rdk/devices/opensource/intel-x86-pc/emulator/sysint;module=.;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git/device;name=sysintdevice"

SRC_URI += "file://after_dumplog.conf"
SRC_URI += "file://after_syslog-ng.conf"

do_install_append() {
   install -d ${D}/home/root/authService
   install -d ${D}${systemd_unitdir}/system
   install -m 0755 ${S}/../lib/rdk/insertPartnerId.sh ${D}${base_libdir}/rdk
   install -m 0644 ${S}/../systemd_units/container-setup.service ${D}${systemd_unitdir}/system
}

do_install_append_client() {
    if [ -f ${D}${systemd_unitdir}/system/virtual-moca-iface.service ]; then
        rm ${D}${systemd_unitdir}/system/virtual-moca-iface.service
    fi
}

SYSTEMD_SERVICE_${PN}_remove_client = "virtual-moca-iface.service"
SYSTEMD_SERVICE_${PN} += "container-setup.service"

FILES_${PN} += "/home/root/authService/"
