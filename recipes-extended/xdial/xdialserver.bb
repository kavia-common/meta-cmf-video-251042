# If not stated otherwise in this file or this component's Licenses.txt file the
# following copyright and licenses apply:
#
# Copyright 2019 RDK Management
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

SUMMARY = "DIAL Server"
DESCRIPTION = "RDK DIAL 2.1 server"

LICENSE = "Apache-2.0"
SECTION = "console/utils"
LIC_FILES_CHKSUM = "file://LICENSE;md5=d7a8c87b0741f248c5139ca80a783231"

PV = "2.1+git${SRCREV}"
S = "${WORKDIR}/git"

SRCREV = "${AUTOREV}"

SRC_URI = "${CMF_GITHUB_ROOT}/xdialserver;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GITHUB_MASTER_BRANCH}"

inherit systemd coverity
DEPENDS+="c-ares curl util-linux libxml2 libsoup-2.4 glib-2.0 gssdp pxcore-libnode"

DIAL_INSTALL_PREFIX = "/usr/share/xdial"

do_compile () {
    oe_runmake -C ${S}
}

do_install () {
    install -d ${D}${DIAL_INSTALL_PREFIX}
    install -d ${D}${systemd_unitdir}/system

    install -m0755 ${S}/server/plat/scripts/startXdial.sh ${D}${DIAL_INSTALL_PREFIX}
    install -m0755 ${S}/server/plat/scripts/restartXdial_onAddressChange.sh ${D}${DIAL_INSTALL_PREFIX}
    install -m 0644 ${S}/server/plat/scripts/xdial.service ${D}${systemd_unitdir}/system
    install -m0755 ${S}/server/plat/libgdial-plat.so ${D}${DIAL_INSTALL_PREFIX}
    install -m0755 ${S}/server/gdial-server ${D}${DIAL_INSTALL_PREFIX}
}

INHIBIT_PACKAGE_DEBUG_SPLIT = "1"

SYSTEMD_SERVICE_${PN} = "xdial.service"
SYSTEMD_AUTO_ENABLE = "enable"

FILES_${PN} += "${systemd_unitdir}/system/*"
FILES_${PN} += "${DIAL_INSTALL_PREFIX}/*"
#FILES_${PN} += "${libdir}/*"
TARGET_CC_ARCH += "${LDFLAGS}"

