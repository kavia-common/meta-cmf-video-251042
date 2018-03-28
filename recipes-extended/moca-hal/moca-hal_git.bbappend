SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/mocahal/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/mocahal;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"

do_install_prepend () {
    cp -f ${THISDIR}/common/moca_status.service ${WORKDIR}
}
