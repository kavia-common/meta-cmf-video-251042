SRC_URI_remove = "git://${RDK_GIT}/rdk/components/thirdparty/dimark/tr69-4.4/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tr69generic"
SRC_URI += "${CMF_GIT_ROOT}/components/generic/tr69;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=tr69generic"

SRCREV_tr69generic = ""
SRCREV = "${AUTOREV}"

inherit coverity
