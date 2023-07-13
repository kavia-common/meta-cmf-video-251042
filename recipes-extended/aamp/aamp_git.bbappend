# bb file in meta-rdk-video points to CMF repository
AAMP_RELEASE_TAG_NAME = "${RDK_GIT_BRANCH}"

SRC_URI_remove = "file://aamp-opencdm-cbcs.patch"
SRC_URI += "file://aamp-opencdm-cbcs.patch;apply=no"

SRCREV_aamp = "${AUTOREV}"

DEPENDS += "iarmbus"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' systemd', '', d)}"

CXXFLAGS_append = " -I=${includedir}/rdk/iarmbus/"
CXXFLAGS_append = " -I=${includedir}/rdk/iarmmgrs-hal"

LDFLAGS += "-lpthread -lIARMBus"
LDFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' -lsystemd', '', d)}"

inherit coverity

# we need to patch to code for aamp for wpe-webkit_2.28
do_aamp_patches() {
    cd ${S}

    if [ ! -e aamp_patch3_applied ]; then
        if [ -f ${WORKDIR}/aamp-opencdm-cbcs.patch ]; then
            bbnote "Patching aamp-opencdm-cbcs.patch"
            patch -p1 < ${WORKDIR}/aamp-opencdm-cbcs.patch || echo "ERROR or Patch already applied"
            touch aamp_patch3_applied
        fi
    fi
}
addtask aamp_patches after do_unpack before do_configure

do_install_prepend() {
    if [ ! -d ${S}/../build ]
    then
        install -d ${S}/../build
        if [ ! -f ${S}/../build/aamp-cli ]
        then
            install -m 0755 ${B}/aamp-cli ${S}/../build
        fi
    fi
}
