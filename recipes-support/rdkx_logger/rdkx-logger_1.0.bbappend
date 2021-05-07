SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/rdkx_logger/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=rdkx-logger"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/rdkx_logger;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=rdkx-logger"

inherit coverity

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"
EXTRA_OECONF_append = " --enable-rdkv "
