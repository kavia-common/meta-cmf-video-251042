SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/audioserver/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=audioserver"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/audioserver;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=audioserver"

DEPENDS += "audioserver-headers"

inherit coverity
