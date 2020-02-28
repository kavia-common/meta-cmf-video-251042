# ============================================================================
# RDK MANAGEMENT, LLC CONFIDENTIAL AND PROPRIETARY
# ============================================================================
# This file (and its contents) are the intellectual property of RDK Management, LLC.
# It may not be used, copied, distributed or otherwise  disclosed in whole or in
# part without the express written permission of RDK Management, LLC.
# ============================================================================
# Copyright (c) 2016 RDK Management, LLC. All rights reserved.
# ============================================================================
#
SUMMARY = "Sys mon tool - GENERATE SI CACHE recipe"

DESCRIPTION = "Sys mon tool - GENERATE SI CACHE recipe"

SECTION = "console/utils"

LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://${COREBASE}/../meta-rdk/licenses/Apache-2.0;md5=3b83ef96387f14655fc854ddc3c6bd57"

PV = "${RDK_RELEASE}+git${SRCPV}"

SYSMONTOOL_NAME = "generate_si_cache"

SRC_URI = "${CMF_GIT_ROOT}/rdk/components/generic/rmf_tools/generate_si_cache;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"
SRCREV = "${AUTOREV}"

S = "${WORKDIR}/git"

DEPENDS = "iarmbus iarmmgrs dbus glib-2.0 libxml2"
RDEPENDS_${PN} = "libxml2"
CXXFLAGS += "-I./include -I../../git/include"

inherit autotools pkgconfig coverity
