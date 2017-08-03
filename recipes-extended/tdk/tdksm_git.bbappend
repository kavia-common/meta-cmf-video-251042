SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/tdk/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tdk"
SRC_URI += "git://code.rdkcentral.com/r/tools/tdk;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tdk"
SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/servicemanager/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/SM_stub/servicemanager;name=servicemanager"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/servicemanager;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/SM_stub/servicemanager;name=servicemanager"

SRCREV_tdk = ""
SRCREV = "${AUTOREV}"

EXTRA_OECONF_remove_qemux86mc = " --enable-qemux86mc"
