#This recipe will be removed as soon as we get this merged to main layers (RDK-29662)
SUMMARY = "WPE Framework OpenCDMi module for Widevine Nexus SVP"

LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://LICENSE;md5=1fe8768cbb5fd322f7d50656133549de"

require recipes-extended/rdkservices/include/wpeframework-plugins.inc
DEPENDS += " broadcom-refsw wpeframework"

SRC_URI = "${CMF_GIT_ROOT}/soc/broadcom/components/rdkcentral/OCDM-Widevine-Nexus-SVP;protocol=${CMF_GIT_PROTOCOL};branch=master"
# Revision hash of R1 release
SRCREV = "a8494eaa9ee9806898150957b70c0f0e8dab0d8f"

FILES_${PN} = "${datadir}/WPEFramework/OCDM/*.drm"
