SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/rfc/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=rfc"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/rfc;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=rfc"

DEPENDS += "tr69hostif-headers"

inherit coverity
