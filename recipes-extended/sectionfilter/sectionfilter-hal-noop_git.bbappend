SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/mediaframework/devices/intel-x86-pc/rdkri;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/devices/intel-x86-pc/rdkri/mediaframework;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

CXXFLAGS += " -I${S}/sectionfilter/include"

inherit coverity
