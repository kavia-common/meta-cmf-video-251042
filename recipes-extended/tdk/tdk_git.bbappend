SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/tdk/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=tdk"
SRC_URI += "${CMF_GIT_ROOT}/rdk/tools/tdk;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=tdk"

DEPENDS_append_client = " xupnp"
RDEPENDS_${PN} += " devicesettings"

export MAX_NUM_TUNERS ?= "4"

do_install_prepend () {
    sed -e "s@\[Service\]@\[Service\]\nEnvironment=\"TDK_OFFPLANT=TRUE\"\nExecStartPre=\/bin\/sh -c \'touch /tmp/estbconfigsettings.bin\'\nExecStartPre=\/bin\/sh -c \'touch /tmp/ip_acquired\'\nExecStartPost=\/bin\/sh -c \'touch /tmp/estb_ipv4\'@" -i ${S}/tdk.service
}

inherit coverity
