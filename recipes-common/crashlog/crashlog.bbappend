SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/crashlog/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=crashlog"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/crashlog;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=crashlog"

inherit coverity
