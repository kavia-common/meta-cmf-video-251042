SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/netsrvmgr/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH};name=netsrvmgr"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/netsrvmgr;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};name=netsrvmgr"

DEPENDS_remove = "authservice"

PACKAGECONFIG[lostfound] = ""

#disable virtual interfaces by default.
CXXFLAGS += "-DNO_VIRTUAL_INTERFACES"

PNI_CONFIG_DISABLE_CONNECTIVITY_TEST = "true"
PNI_CONFIG_ALLOW_PNI_TO_DISABLE_WIFI = "false"
