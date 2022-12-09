# bb file in meta-rdk-video points to CMF repository
AAMP_RELEASE_TAG_NAME = "${RDK_GIT_BRANCH}"

SRC_URI_remove = "file://0001-Find-JSC-include-path.patch"
SRC_URI += "file://0001-Find-JSC-include-path.patch;apply=no"

SRC_URI_remove = "file://0001-Updated-Find-JSC-include-path.patch"
SRC_URI += "file://0001-Updated-Find-JSC-include-path.patch;apply=no"

SRCREV_aamp = "${AUTOREV}"

DEPENDS += "iarmbus"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' systemd', '', d)}"

CXXFLAGS_append = " -I=${includedir}/rdk/iarmbus/"
CXXFLAGS_append = " -I=${includedir}/rdk/iarmmgrs-hal"

LDFLAGS += "-lpthread -lIARMBus"
LDFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', ' -lsystemd', '', d)}"

inherit coverity

# we need to patch to code for aamp
do_aamp_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        bbnote "Patching 0001-Find-JSC-include-path.patch"
        patch -p1 < ${WORKDIR}/0001-Find-JSC-include-path.patch || echo "ERROR or Patch already applied"

        bbnote "Patching 0001-Updated-Find-JSC-include-path.patch"
        patch -p1 < ${WORKDIR}/0001-Updated-Find-JSC-include-path.patch || echo "ERROR or Patch already applied"

        touch patch_applied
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
