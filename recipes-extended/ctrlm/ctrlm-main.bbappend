SRC_URI_append = " \
    ${CMF_GITHUB_ROOT}/control-vendor-rdk;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_MAIN_BRANCH};destsuffix=git/cpc;name=ctrlm-vendor \
"
SRCREV_ctrlm-vendor = "${AUTOREV}"

DEPENDS_append = " ctrlm-headers"

EXTRA_OECONF_append = " --enable-cpc"

EXTRA_OECONF_append_dunfell = " --enable-dunfell-build"
