FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

SRC_URI_remove = "git://github.com/rdkcentral/rdkservices.git;protocol=git;branch=main"
SRC_URI += " git://github.com/rdkcentral/rdkservices.git;protocol=https;branch=main"
SRC_URI += " file://0001-RDKCOM-2201-RDKService-plugin-config-configurable.patch"
SRC_URI += " file://warehouse-rdkservices.patch"
SRC_URI += " ${@bb.utils.contains('DISTRO_FEATURES', 'tinyrdk', ' file://0002-Listen-to-keyevents.patch','', d)}"
SRC_URI += " ${@bb.utils.contains('DISTRO_FEATURES', 'rialto', ' file://0003-RDKCOM-3921-Gracefull-exit-on-failures.patch','', d)}"
SRC_URI += " ${@bb.utils.contains('DISTRO_FEATURES', 'rialto', ' file://0004-RDKDEV-771-socket-wait-for-active-state.patch','', d)}"
SRC_URI += " ${@bb.utils.contains('DISTRO_FEATURES', 'wpe_r4', ' file://0105-fix-ocdm-acquire-typo.patch', '', d)}"

#THUNDER42 TODO
SRC_URI += " file://0001-Rialto-error_fix_rdkservicesupgrade.patch"
SRC_URI += " file://0001-Proxycast_error_Thunder_R4_2.patch"

inherit coverity
#Common package config for all accelerator and rpi devices
PACKAGECONFIG_remove =  " \
			activitymonitor stateobserver \
			${@bb.utils.contains('DISTRO_FEATURES', 'rdk-tv', '',' hdmiinput avinput', d)} \
			"

PACKAGECONFIG_append =  " ${@bb.utils.contains('DISTRO_FEATURES', 'wifi',              ' wifimanager', ' ', d)} "
PACKAGECONFIG_append =  " deviceinfo playerinfo displayinfo usbaccess"

DISPLAYSETTINGS_AUTOSTART       ?= "true"
DISPLAYSETTINGS_PRECONDITIONS   ?= ""
PLUGIN_DISPLAYSETTINGS_DEPENDS  ?= ""
PLUGIN_DISPLAYSETTINGS_RDEPENDS ?= ""

SYSTEM_AUTOSTART        ?= "true"
SYSTEM_PRECONDITIONS    ?= ""
PLUGIN_SYSTEM_DEPENDS   ?= ""
PLUGIN_SYSTEM_RDEPENDS  ?= ""

PACKAGECONFIG[displaysettings]      = "-DPLUGIN_DISPLAYSETTINGS=ON \
                                       -DPLUGIN_DISPLAYSETTINGS_AUTOSTART=${DISPLAYSETTINGS_AUTOSTART} \
                                       -DPLUGIN_DISPLAYSETTINGS_PRECONDITIONS_EXTRA="${DISPLAYSETTINGS_PRECONDITIONS}" \
                                       , -DPLUGIN_DISPLAYSETTINGS=OFF \
                                       , ${PLUGIN_DISPLAYSETTINGS_DEPENDS}, ${PLUGIN_DISPLAYSETTINGS_RDEPENDS}"

PACKAGECONFIG[systemservices]       = "-DPLUGIN_SYSTEMSERVICES=ON \
                                       -DPLUGIN_SYSTEM_AUTOSTART=${SYSTEM_AUTOSTART} \
                                       -DPLUGIN_SYSTEM_PRECONDITIONS_EXTRA="${SYSTEM_PRECONDITIONS}" \
                                       , -DPLUGIN_SYSTEMSERVICES=OFF \
                                       , ${PLUGIN_SYSTEM_DEPENDS}, ${PLUGIN_SYSTEM_RDEPENDS}"
PACKAGECONFIG[rdkservicestest]      = "-DRDK_SERVICES_TEST=ON,,gtest"

PACKAGECONFIG_append = " ${@bb.utils.contains('DISTRO_FEATURES', 'enable-rdkv-bt-voice', 'voiceremotecontrol', '', d)} "
PACKAGECONFIG[voiceremotecontrol] = "-DPLUGIN_REMOTECONTROL=ON, -DPLUGIN_REMOTECONTROL=OFF, ctrlm iarmmgrs iarmbus, ctrlm iarmmgrs iarmbus"

PACKAGECONFIG[rialto] = "-DRIALTO_FEATURE=ON, -DRIALTO_FEATURE=OFF, rialto-servermanager-lib"
PACKAGECONFIG_append = " ${@bb.utils.contains('DISTRO_FEATURES', 'rialto', 'rialto', '', d)}"
PACKAGECONFIG[hdmicecsink]          = "-DPLUGIN_HDMICECSINK=ON,-DPLUGIN_HDMICECSINK=OFF,iarmbus iarmmgrs devicesettings hdmicec,iarmbus devicesettings hdmicec"

PACKAGECONFIG_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'ctrlm', '', 'remotecontrol', d)}"

DEPENDS_remove_ipclient = "audiocapturemgr"
DEPENDS_remove_ipclient = "storagemanager"

do_install_append () {
      sed -i 's/\"assign\":\ \[/\"assign\":\ \[{\"url\":\"\*:\/\/apps.rdkcentral.com\",\"role\":\"privileged\"},/' ${D}${sysconfdir}/thunder_acl.json
}

CXXFLAGS += " -I${STAGING_DIR_TARGET}${includedir}/rdk/iarmbus "

DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'ctrlm', ' ctrlm-headers', '', d)}"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'ctrlm', ' ctrlm-main', '', d)}"
