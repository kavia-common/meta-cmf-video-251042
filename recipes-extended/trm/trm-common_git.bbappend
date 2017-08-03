SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/trm/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/trm;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"

CXXFLAGS += " -DUSE_AUTHSERVICE_STUB "
