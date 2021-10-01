SRC_URI_append = " \
    ${CMF_GITHUB_ROOT}/control-vendor-rdk;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_MAIN_BRANCH};destsuffix=git/cpc;name=ctrlm-vendor \
"
SRCREV_ctrlm-vendor = "${AUTOREV}"

DEPENDS_append = " ctrlm-headers"

FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://ControlMgr_build.patch;apply=no"

# we need to patch to code for appmanager
do_ctrlm_main_patches() {

    cd ${S}
    if [ ! -e patch_applied ]; then
        bbnote "Patching ControlMgr_build.patch"
        patch -p1 < ${WORKDIR}/ControlMgr_build.patch
        touch patch_applied
    fi
}
addtask ctrlm_main_patches after do_unpack before do_configure

EXTRA_OECONF_append = " --enable-cpc"

EXTRA_OECONF_append_dunfell = " --enable-dunfell-build"

EXTRA_OECONF_append = "${@bb.utils.contains('DISTRO_FEATURES', 'build_for_sky', ' --enable-ble', ' ', d)}"
DEPENDS_append = "${@bb.utils.contains('DISTRO_FEATURES', 'build_for_sky', ' libevdev', ' ', d)}"
LDFLAGS_append = "${@bb.utils.contains('DISTRO_FEATURES', 'build_for_sky', ' -levdev', ' ', d)}"

RDEPENDS_${PN}_append = "${@bb.utils.contains('DISTRO_FEATURES', 'build_for_sky', ' asbluetoothrcu', ' ', d)}"
CXXFLAGS_append = "${@bb.utils.contains('DISTRO_FEATURES', 'build_for_sky', ' -DCTRLM_NETWORK_BLE -DDEEPSLEEP_CLOSE_DB', '  -DCTRLM_HOST_DECRYPTION_NOT_SUPPORTED', d)}"
