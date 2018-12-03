SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/mediaframework/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/components/generic/mediaframework;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

do_install() {
        install -d ${D}${bindir}
        cp -R ${B}/gtestApp ${D}${bindir}
}
