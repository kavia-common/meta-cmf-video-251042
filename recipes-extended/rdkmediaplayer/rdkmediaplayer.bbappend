SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/rdkmediaplayer/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/rdkmediaplayer;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"

inherit coverity

EXTRA_OECONF += " --disable-comcast-build"
