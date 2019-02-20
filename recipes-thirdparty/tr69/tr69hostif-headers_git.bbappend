SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/tr69hostif/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/tr69hostif;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

PACKAGES = "${PN} ${PN}-dbg"
FILES_${PN}-dbg = "${includedir}/*"
