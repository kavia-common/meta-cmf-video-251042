DEPENDS += "breakpad-wrapper"
LDFLAGS += "-lbreakpadwrapper"

CXXFLAGS += " -DRT_PLATFORM_LINUX -I${STAGING_INCDIR}/pxcore "
