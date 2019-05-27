SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/ttsengine/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/ttsengine;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

inherit coverity

do_compile_prepend () {
        oe_runmake -C ${S} -f Makefile clean
}
