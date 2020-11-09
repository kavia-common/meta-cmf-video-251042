SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/storagemanager/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/storagemanager;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

DEPENDS += "breakpad-wrapper"
LDFLAGS += "-lbreakpadwrapper"

PACKAGECONFIG_remove_krogoth = " refactored"
