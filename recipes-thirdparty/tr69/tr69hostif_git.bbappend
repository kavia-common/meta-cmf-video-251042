SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/tr69hostif/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tr69hostif"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/tr69hostif;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=tr69hostif"

SRCREV_tr69hostif = ""
SRCREV = "${AUTOREV}"

inherit coverity

DEPENDS_append_hybrid = " netsrvmgr"
RDEPENDS_${PN}_append_hybrid += " netsrvmgr"

#PACKAGECONFIG_hybrid += "moca"
