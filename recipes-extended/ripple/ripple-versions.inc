RIPPLE_BRANCH = "main"
RIPPLE_VERSION = "0.6.0"
CARGO_SRC_DIR = ""

# services inherited
inherit systemd cargo crate-fetch

#dependencies from crates.io
require include/firebolt-dependencies.inc

#Source code details
OPEN_RIPPLE_SRCVER_RELEASE="05fa508c1ad66e839dc9b14996c31f380eadcfbc"
OPEN_RIPPLE_SRCURI = "gitsm://github.com/rdkcentral/Ripple.git;protocol=https;branch=${RIPPLE_BRANCH};name=rmain;destsuffix=Ripple"
OPEN_RIPPLE_SRCVER = "${@bb.utils.contains('DISTRO_FEATURES','FIREBOLT_RIPPLE_EDGE','${AUTOREV}','${OPEN_RIPPLE_SRCVER_RELEASE}',d)}"
OPEN_RIPPLE_S="${WORKDIR}/Ripple"

