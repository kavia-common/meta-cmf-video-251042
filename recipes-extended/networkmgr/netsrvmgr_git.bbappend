DEPENDS_remove = "authservice"

PACKAGECONFIG_remove = "lostfound"

#disable virtual interfaces by default.
CXXFLAGS += "-DNO_VIRTUAL_INTERFACES"

PNI_CONFIG_DISABLE_CONNECTIVITY_TEST = "true"
PNI_CONFIG_ALLOW_PNI_TO_DISABLE_WIFI = "false"

#add iarm-event-sender for ipclient profile
RDEPENDS_${PN} += "${@bb.utils.contains("DISTRO_FEATURES", "ipclient", "iarm-event-sender", "", d)}"
