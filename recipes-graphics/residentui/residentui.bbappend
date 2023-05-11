# To installl the restricted icon pack.

SRC_URI += "${@bb.utils.contains('DISTRO_FEATURES', 'use-restricted-iconpack', 'https://artifactory.rdkcentral.com/artifactory/accelerator-ui/icon/Icons-Optimal.tar.gz;name=uirealicons;subdir=git/accelerator-home-ui/dist/static/images/', '', d)}"

SRC_URI[uirealicons.sha256sum] = "c7266864e4c37287817d3025e37f11373965762f32a5450668b1f5f0d9a3a108"

