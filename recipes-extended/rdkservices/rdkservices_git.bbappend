# Unpin rdkservice to build tip of master
SRCREV = "${AUTOREV}"

SRC_URI_remove = "git://github.com/rdkcentral/rdkservices.git;protocol=git;branch=main"
SRC_URI += "${CMF_GITHUB_ROOT}/rdkservices.git;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_RDKSERVICES_BRANCH}"

inherit coverity
