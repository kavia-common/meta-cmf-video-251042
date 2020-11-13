SRC_URI_remove = "git://github.com/rdkcentral/RDKShell;branch=master"
SRC_URI += "${CMF_GITHUB_ROOT}/RDKShell;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_MASTER_BRANCH}"

SRCREV = "${AUTOREV}"

inherit coverity
