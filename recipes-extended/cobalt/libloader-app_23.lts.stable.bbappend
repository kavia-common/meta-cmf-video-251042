STARBOARD_SRCREV = "04f642fd026fb90bfd5c47b851beb551824aac9c"
# switch to latest starboard including CBCS support in
# https://code.rdkcentral.com/r/plugins/gitiles/rdk/components/generic/cobalt/+/910803ddf06ddeef8dea85421a5c828e4b44b3d4
STARBOARD_SRCREV = "04f642fd026fb90bfd5c47b851beb551824aac9c"

PACKAGECONFIG[cbcs]       = "rdk_enable_cbcs=true,rdk_enable_cbcs=false,,"
PACKAGECONFIG_append = " cbcs"
