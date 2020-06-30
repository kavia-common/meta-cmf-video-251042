# Unpin rdkservice to build tip of master
SRCREV = "${AUTOREV}"

SRC_URI_remove = "file://0001-Fix-DisplayInfo-build-with-SDK-14.4.patch"
SRC_URI += "file://0001-Fix-DisplayInfo-build-with-SDK-14.4.patch;apply=no"

# we need to patch to code for RPi camera
do_rdkservices_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        patch -p1 < ${WORKDIR}/0001-Fix-DisplayInfo-build-with-SDK-14.4.patch
        touch patch_applied
    fi
}
addtask rdkservices_patches after do_unpack before do_compile

inherit coverity
