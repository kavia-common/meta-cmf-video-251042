# bb file in meta-rdk-video points to CMF repository
AAMP_ABR_RELEASE_TAG_NAME = "${RDK_GIT_BRANCH}"

PV = "${RDK_RELEASE}"
SRCREV_aamp-abr = "${AUTOREV}"

inherit coverity
