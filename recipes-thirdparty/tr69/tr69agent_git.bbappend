SRC_URI_remove = "git://${RDK_GIT}/rdk/components/thirdparty/dimark/tr69-4.4/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tr69"
SRC_URI += "git://code.rdkcentral.com/r/components/generic/tr69;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tr69"

SRCREV_tr69 = ""
SRCREV = "${AUTOREV}"
