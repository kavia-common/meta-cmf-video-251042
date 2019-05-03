SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/closedcaption/soc/noop/common;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/devices/intel-x86-pc/rdkemulator/closedcaption-hal-noop;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

inherit coverity
