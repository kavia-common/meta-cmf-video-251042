FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://0001-RFC_control_via_xconf.patch;apply=no"

do_rfc_patches() {
    cd ${S}
    if [ ! -e patch_applied ]; then
        bbnote "Patching 0001-RFC_control_via_xconf"
        patch -p1 < ${WORKDIR}/0001-RFC_control_via_xconf.patch
        touch patch_applied
    fi
}

addtask rfc_patches after do_unpack do_patch before do_configure

