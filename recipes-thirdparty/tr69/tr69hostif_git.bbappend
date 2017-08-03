SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/tr69hostif/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tr69hostif"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/tr69hostif;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tr69hostif"

SRCREV_tr69hostif = ""
SRCREV = "${AUTOREV}"

#PACKAGECONFIG_hybrid += "moca"
