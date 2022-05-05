FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

SRC_URI_remove = "git://github.com/rdkcentral/ThunderInterfaces.git;protocol=git;branch=R2;name=wpeframework-interfaces"
SRC_URI += "git://github.com/rdkcentral/ThunderInterfaces.git;protocol=https;branch=R2;name=wpeframework-interfaces"

SRC_URI += " file://121-RDKDEV-202_Additional_DTV_APIs.patch"
SRC_URI_append_morty = " ${@bb.utils.contains('DISTRO_FEATURES', 'streamfs', 'file://RDKDEV-300_Add_LinerPlaybackControl_json.patch', '', d)}"
