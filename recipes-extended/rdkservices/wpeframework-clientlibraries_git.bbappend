FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI += "file://0021-move-the-SOC-specific-svp-transformation-to-gst-svp.patch \
           file://0001-link-secapi-crypto.patch \
           file://0026-Send_empty_buffer_on_noBoundKeyMsg.patch \
           file://0002-openssl-api-based-on-openssl-version.patch \
           file://0001-RDK-31882-Add-GstCaps-parsing-in-OCDM-to-wpeframework-clientlibraries.patch \
           file://0001-RDK-29803-SoC-Independent-SVP-support.patch \
           file://0008-added-opencdm_gstreamer_transform_caps-method.patch \
           file://0009-DELIA-51340.patch \
           "
