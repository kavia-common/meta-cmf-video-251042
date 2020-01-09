SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/gst-plugins-rdk/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/gst-plugins-rdk;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

PACKAGECONFIG_remove = "tee"

inherit coverity
