SRC_URI_remove = "git://code.rdkcentral.com/r/rdk/components/generic/gst-plugins-rdk-aamp;protocol=https;branch=master"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/gst-plugins-rdk-aamp;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH};name=gstpluginsrdkaamp"

PV = "${RDK_RELEASE}"
SRCREV_gstpluginsrdkaamp = "${AUTOREV}"
SRCREV_FORMAT = "gst-plugins-rdk-aamp"

inherit coverity
