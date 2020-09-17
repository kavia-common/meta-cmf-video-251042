SUMMARY = "WPE Framework common plugins"
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://LICENSE;md5=39fb5e7bc6aded7b6d2a5f5aa553425f"

PR = "r1"

SRC_URI = "git://github.com/rdkcentral/ThunderNanoServices.git;protocol=git;branch=master;name=thunderservices"
# revision: 10 Aug 2020, to match with Thunder R1 release
SRCREV = "b69c3ccc609f80f57c4cdc9c23a34f63d38c3798"

SRCREV_FORMAT = "thunderservices"

DEPENDS = "wpeframework"

# ----------------------------------------------------------------------------
require recipes-extended/rdkservices/include/wpeframework-plugins.inc
include recipes-extended/rdkservices/include/remotecontrol.inc
include include/firmwarecontrol.inc

# ----------------------------------------------------------------------------
PACKAGECONFIG ?= " \
    sharedlibs \
"

PACKAGECONFIG[bluetoothcontrol] = "-DPLUGIN_BLUETOOTH=ON -DPLUGIN_BLUETOOTH_AUTOSTART=true,-DPLUGIN_BLUETOOTH=OFF,,bluez5"
PACKAGECONFIG[bluetoothremote]  = "-DPLUGIN_BLUETOOTHREMOTECONTROL=ON -DPLUGIN_BLUETOOTHREMOTECONTROL_AUTOSTART=true,-DPLUGIN_BLUETOOTHREMOTECONTROL=OFF,"
PACKAGECONFIG[sharedlibs]       = "-DBUILD_SHARED_LIBS=ON,,"

# ----------------------------------------------------------------------------
EXTRA_OECMAKE += " \
    -DBUILD_REFERENCE=${SRCREV} \
"

# ----------------------------------------------------------------------------
FILES_${PN} += "${libdir}/*.so ${datadir}/WPEFramework/* /var/www/index.html"
FILES_${PN} += "${includedir}/WPEFramework/*"
FILES_${PN}-dev += "${libdir}/cmake/*"

INSANE_SKIP_${PN} += "libdir staticdev dev-so"
INSANE_SKIP_${PN}-dbg += "libdir"
