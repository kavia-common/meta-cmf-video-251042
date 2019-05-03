SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/tr69hostif/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tr69hostif"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/tr69hostif;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=tr69hostif"

SRCREV_tr69hostif = ""
SRCREV = "${AUTOREV}"

DEPENDS_remove = "bluetooth-leappmgr"
RDEPENDS_${PN}_remove = "bluetooth-leappmgr"

inherit coverity

#PACKAGECONFIG_hybrid += "moca"
