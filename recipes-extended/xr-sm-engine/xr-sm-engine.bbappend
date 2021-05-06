SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/xrpSMEngine/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xrpSMEngine"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/xrpSMEngine;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=xrpSMEngine"

inherit coverity
