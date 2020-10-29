SRC_URI_remove = "${CMF_GIT_ROOT}/rdk/components/generic/gst-plugins-rdk-aamp;protocol=${CMF_GIT_PROTOCOL};branch=${AAMP_GST_PLUG_IN_RELEASE_TAG_NAME};nobranch=1"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/gst-plugins-rdk-aamp;protocol=${CMF_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};nobranch=1"

PV = "${RDK_RELEASE}"
SRCREV_gstpluginsrdkaamp = "${AUTOREV}"
SRCREV_FORMAT = "gst-plugins-rdk-aamp"

inherit coverity

DEPENDS += "devicesettings"
RDEPENDS_${PN} += "devicesettings"
