SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/tdk/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tdk"
SRC_URI += "${CMF_GIT_ROOT}/tools/tdk;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tdk"

SRCREV_tdk = ""
SRCREV = "${AUTOREV}"

export MAX_NUM_TUNERS ?= "4"
DEPENDS_append_client = " xupnp"

DEPENDS_remove_hybrid = "snmp"

EXTRA_OECONF_remove_qemux86mc = " --enable-qemux86mc"

DEPENDS_append = " pxcore-libnode"

do_install_prepend () {
    sed -e "s@\[Service\]@\[Service\]\nEnvironment=\"TDK_OFFPLANT=TRUE\"\nExecStartPre=\/bin\/sh -c \'touch /tmp/estbconfigsettings.bin\'\nExecStartPre=\/bin\/sh -c \'touch /tmp/ip_acquired\'\nExecStartPost=\/bin\/sh -c \'touch /tmp/estb_ipv4\'@" -i ${S}/tdk.service
}
