FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

SRC_URI_remove = "git://github.com/rdkcentral/rdkservices.git;protocol=git;branch=main"
SRC_URI += " git://github.com/rdkcentral/rdkservices.git;protocol=https;branch=main"
SRC_URI += " file://0001-RDKCOM-2201-RDKService-plugin-config-configurable.patch"
SRC_URI += " file://0001-RDK-33247-Launch_WPE_container.patch"
SRC_URI += " file://0001-RDK-32095-Launch_netflix_container.patch"
SRC_URI += " file://warehouse-rdkservices.patch"
SRC_URI_append_morty = " ${@bb.utils.contains('DISTRO_FEATURES', 'streamfs', 'file://RDKDEV-286_Added_LinearPlaybackControl_plugin.patch', '', d)}"

inherit coverity
#Common package config for all accelerator and rpi devices
PACKAGECONFIG_remove =  "hdmiinput activitymonitor stateobserver avinput"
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

DEPENDS_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'ipclient', ' audiocapturemgr storagemanager', '', d)}"
do_install_append () {
      sed -i 's/\"assign\":\ \[/\"assign\":\ \[{\"url\":\"\*:\/\/apps.rdkcentral.com\",\"role\":\"privileged\"},/' ${D}${sysconfdir}/thunder_acl.json
}

DEPENDS += " iarmbus"
DEPENDS += " ctrlm-headers"
DEPENDS += " ctrlm-main"
