# To installl the restricted icon pack.

SRC_URI += "${@bb.utils.contains('DISTRO_FEATURES', 'use-restricted-iconpack', 'https://artifactory.rdkcentral.com/artifactory/accelerator-ui/icon/Icons-Optimal.tar.gz;name=uirealicons;subdir=git/accelerator-home-ui/dist/static/images/', '', d)}"

SRC_URI[uirealicons.sha256sum] = "43531021b6f3faa534de2b15073c8145a3ad9dc70a131427321a2da698636860"

