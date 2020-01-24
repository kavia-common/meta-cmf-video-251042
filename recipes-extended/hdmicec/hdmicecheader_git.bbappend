SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/hdmicec/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/hdmicec;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

PACKAGES = "${PN} ${PN}-dbg"
FILES_${PN} = "${includedir}/ccec/drivers/*.h"
FILES_${PN}-dbg = "${includedir}/ccec/drivers/*.h"
