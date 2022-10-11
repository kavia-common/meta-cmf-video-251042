require thunder-override.inc
FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"
SRC_URI += " ${@bb.utils.contains('DISTRO_FEATURES', 'DOBBY_CONTAINERS','file://0001-processcontainer-build-error-fix.patch', '',d)}"
