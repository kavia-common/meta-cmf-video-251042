SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/rmf_mediastreamer/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=rmfmediastreamergeneric"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/rmf_mediastreamer;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=rmfmediastreamergeneric"

SRCREV_rmfmediastreamergeneric = ""
SRCREV = "${AUTOREV}"

DEPENDS += "gnutls"
DEPENDS += "breakpad-wrapper"
LDFLAGS += "-lbreakpadwrapper"

CXXFLAGS += " -DRT_PLATFORM_LINUX -I${STAGING_INCDIR}/pxcore "
