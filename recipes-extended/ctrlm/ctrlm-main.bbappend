SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/control/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=ctrlm-main"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/control;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=ctrlm-main"

SRC_URI_append = " \
    ${CMF_GITHUB_ROOT}/control-vendor-rdk;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_MAIN_BRANCH};destsuffix=git/cpc;name=ctrlm-vendor \
"
SRCREV_ctrlm-vendor = "${AUTOREV}"

DEPENDS_append = " ctrlm-headers"

EXTRA_OECONF_remove = " GIT_BRANCH=${RDK_GIT_BRANCH}"
EXTRA_OECONF_append = " GIT_BRANCH=${CMF_GIT_BRANCH}"

EXTRA_OECONF_append = " --enable-cpc"