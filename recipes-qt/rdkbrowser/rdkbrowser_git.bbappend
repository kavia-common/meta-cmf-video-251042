SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/rdkbrowser/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/rdkbrowser;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/servicemanager/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=servicemanager;name=browserservicemanager"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/servicemanager;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=servicemanager;name=browserservicemanager"
SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/rdkapps/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/rdkapps;name=rdkbrowserapps"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/rdkapps;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/rdkapps;name=rdkbrowserapps"

SRCREV_rdkbrowserapps = "${AUTOREV}"
