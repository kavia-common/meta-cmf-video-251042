SUMMARY = "RDK AAMP component"
SECTION = "qtapps"
LICENSE = "RDK"
LIC_FILES_CHKSUM = "file://base16.h;md5=4fba23af4b0032a6d5395154ff35366c"
PV = "${RDK_RELEASE}+git${SRCREV}"

SRCREV = "${AUTOREV}"

DEPENDS += "curl libdash"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'gstreamer1', 'gstreamer1.0', 'gstreamer', d)}"
DEPENDS += "virtual/gst-plugins-playersinkbin"
NO_RECOMMENDATIONS = "1"

SRC_URI = "${CMF_GIT_ROOT}/components/generic/aamp;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
S = "${WORKDIR}/git/"

DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'webkit', 'qtwebkit', '', d)}"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES', 'rdkbrowser2', 'wpe-webkit', '', d)}"
DEPENDS += "closedcaption"

# IARM and device settings support
CXXFLAGS += "-I${STAGING_INCDIR}/rdk/iarmbus -I${STAGING_INCDIR}/rdk/iarmmgrs-hal -I${STAGING_INCDIR}/rdk/ds -I${STAGING_INCDIR}/rdk/ds-hal -I${STAGING_INCDIR}/rdk/ds-rpc -I${STAGING_INCDIR}/systemd"

inherit cmake
EXTRA_OECMAKE += " -DCMAKE_USE_RDK_PLUGINS=1"
EXTRA_OECMAKE += " -DCMAKE_AAMP_CC_ENABLED=1"
EXTRA_OECMAKE += " -DCMAKE_CONTENT_METADATA_IPDVR_ENABLED=1"
EXTRA_OECMAKE += "${@bb.utils.contains('DISTRO_FEATURES', 'webkit', ' -DCMAKE_QT5WEBKIT_JSBINDINGS=1', '', d)}"
EXTRA_OECMAKE += "${@bb.utils.contains('DISTRO_FEATURES', 'rdkbrowser2', ' -DCMAKE_WPEWEBKIT_JSBINDINGS=1', '', d)}"
EXTRA_OECMAKE += " -DCMAKE_BUILD_TYPE=Debug"
#ALLOW_EMPTY_${PN} = "1"
#ALLOW_EMPTY_${PN}-dbg = "1"
PACKAGES = "${PN} ${PN}-dbg"

FILES_${PN} += "${libdir}/lib*.so"
FILES_${PN} += "${libdir}/aamp/lib*.so"
FILES_${PN} +="${libdir}/gstreamer-1.0/lib*.so"
FILES_${PN}-dbg += "${includedir}/*"
FILES_${PN}-dbg +="${libdir}/gstreamer-1.0/.debug/*"

INSANE_SKIP_${PN} = "dev-so"

inherit comcast-breakpad coverity

do_install_append() {
    rm -rf ${D}/${bindir}
}
