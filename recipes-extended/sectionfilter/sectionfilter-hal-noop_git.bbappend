SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/mediaframework/devices/intel-x86-pc/rdkri;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "git://code.rdkcentral.com/r/devices/intel-x86-pc/rdkri/mediaframework;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"

CXXFLAGS += " -I${S}/sectionfilter/include"
