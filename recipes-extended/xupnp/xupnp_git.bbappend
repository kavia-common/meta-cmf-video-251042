SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/xupnp/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xupnp"
SRC_URI += "git://code.rdkcentral.com/r/rdk/components/generic/xupnp;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=xupnp"

SRCREV_xupnp = ""
SRCREV = "${AUTOREV}"

DEPENDS_remove = "fog"
