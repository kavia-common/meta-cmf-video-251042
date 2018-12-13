SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/servicemanager/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=servicemanager"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/servicemanager;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=servicemanager"
SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/servicemanager/soc/${SVCMGR_PLATFORM_SOC_NAME}/${SVCMGR_PLATFORM_SOC};protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};destsuffix=git/platform/${SVCMGR_PLATFORM_SOC};name=svcmgrplat"
SRC_URI += "${CMF_GIT_ROOT}/rdk/devices/intel-x86-pc/emulator/servicemanager;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git/platform/rdkemulator;name=svcmgrplat"

SRCREV_servicemanager = "${RDK_GIT_BRANCH}"
SRCREV_svcmgrplat = "${RDK_GIT_BRANCH}"

DEPENDS_remove = "tts"
DEPENDS_remove = "virtual/secapi"
