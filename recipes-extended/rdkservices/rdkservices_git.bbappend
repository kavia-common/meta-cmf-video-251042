# Unpin rdkservice to build tip of master
SRCREV = "${AUTOREV}"

SRC_URI_remove = "git://github.com/rdkcentral/rdkservices.git;protocol=git;branch=main"
SRC_URI += "${CMF_GITHUB_ROOT}/rdkservices.git;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_RDKSERVICES_BRANCH}"

SRC_URI_remove = "file://0001-Fix-DisplayInfo-build-with-SDK-14.4.patch"
SRC_URI_remove = "file://0003-OpenCDM-optimize-isTypeSupported.patch"
SRC_URI_remove = "file://0002-RDK-28534-Comcast-Security-Agent-changes.patch"
SRC_URI_remove = "file://0001-RDKShell.patch"
SRC_URI_remove = "file://0001-DELIA-45155-4.4_p1v-build-fail-wit-revert-RDK-25879.patch"

SRC_URI += "file://0001-Fix-DisplayInfo-build-with-SDK-14.4.patch;apply=no"
SRC_URI += "file://0003-OpenCDM-optimize-isTypeSupported.patch;apply=no"
SRC_URI += "file://0002-RDK-28534-Comcast-Security-Agent-changes.patch;apply=no"
SRC_URI += "file://0001-RDKShell.patch;apply=no"
SRC_URI += "file://0001-DELIA-45155-4.4_p1v-build-fail-wit-revert-RDK-25879.patch;apply=no"

# we need to patch to code for rdkservices
do_rdkservices_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        patch -p1 < ${WORKDIR}/0001-Fix-DisplayInfo-build-with-SDK-14.4.patch
        patch -p1 < ${WORKDIR}/0003-OpenCDM-optimize-isTypeSupported.patch
        patch -p1 < ${WORKDIR}/0002-RDK-28534-Comcast-Security-Agent-changes.patch
        patch -p1 < ${WORKDIR}/0001-RDKShell.patch
        patch -p1 < ${WORKDIR}/0001-DELIA-45155-4.4_p1v-build-fail-wit-revert-RDK-25879.patch
        touch patch_applied
    fi
}
addtask rdkservices_patches after do_unpack before do_configure

inherit coverity
