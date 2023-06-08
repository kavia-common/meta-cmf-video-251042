SRC_URI_remove = "git://github.com/rdkcentral/ThunderClientLibraries.git;protocol=git;branch=R4;name=wpeframework-clientlibraries"
SRC_URI += "git://github.com/rdkcentral/ThunderClientLibraries.git;protocol=https;branch=R4;name=wpeframework-clientlibraries"

EXTRA_OECMAKE += " -DUSE_PROVISIONING=OFF -DBUILD_CRYPTOGRAPHY_TESTS=OFF"

