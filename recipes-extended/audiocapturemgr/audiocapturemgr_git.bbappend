SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/audiocapturemgr/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=audiocapturemgr"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/audiocapturemgr;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=audiocapturemgr"

SRCREV_audiocapturemgr = ""
SRCREV = "${AUTOREV}"

inherit coverity
