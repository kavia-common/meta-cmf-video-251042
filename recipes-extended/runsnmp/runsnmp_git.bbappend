SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/mediaframework/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/components/generic/mediaframework;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"

EXTRA_OECONF_remove += "--enable-yocto"
DEPENDS_remove = "snmpmanager-priv"
