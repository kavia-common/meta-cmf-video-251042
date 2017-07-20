SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/rdkbrowser/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/rdkbrowser;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/servicemanager/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=servicemanager;name=browserservicemanager"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/servicemanager;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=servicemanager;name=browserservicemanager"
