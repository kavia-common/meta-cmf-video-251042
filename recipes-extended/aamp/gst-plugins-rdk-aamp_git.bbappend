# bb file in meta-rdk-video points to CMF repository
AAMP_GST_PLUG_IN_RELEASE_TAG_NAME = "${RDK_GIT_BRANCH}"

SRCREV_gstplug-rdk-aamp = "${AUTOREV}"

inherit coverity

DEPENDS += "devicesettings"
RDEPENDS_${PN} += "devicesettings"
