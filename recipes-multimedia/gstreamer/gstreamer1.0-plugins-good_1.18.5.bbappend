# add missing patch not included in
# https://code.rdkcentral.com/r/c/rdk/components/generic/rdk-oe/meta-rdk-ext/+/85769
SRC_URI += "file://0001-added-support-for-cbcs-encryption-scheme.patch"

# 2 additional patch from LGI
FILESEXTRAPATHS_prepend := "${THISDIR}/files:"
SRC_URI += "file://0040-qtdemux-senc-parser-handle-empty-iv.patch"
SRC_URI += "file://0041-qtdemux-senc-parser-parse-from-traf-box.patch"
