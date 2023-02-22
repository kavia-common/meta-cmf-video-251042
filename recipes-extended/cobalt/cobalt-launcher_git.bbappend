SRC_URI_remove = "git://code.rdkcentral.com/r/rdk/components/generic/cobalt-launcher;protocol=https;branch=master"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/cobalt-launcher;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH};"

SRCREV = "${AUTOREV}"

inherit coverity
