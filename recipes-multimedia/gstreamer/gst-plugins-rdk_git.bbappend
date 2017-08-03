SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/gst-plugins-rdk/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "git://code.rdkcentral.com/r/components/generic/gst-plugins-rdk;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"

PACKAGECONFIG_remove = "tee"
