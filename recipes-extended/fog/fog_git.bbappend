SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/fog/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/components/generic/fog;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

DEPENDS_remove = "secclient"
