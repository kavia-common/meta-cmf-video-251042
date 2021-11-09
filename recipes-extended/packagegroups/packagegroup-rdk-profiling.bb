SUMMARY = "Custom package group for rdk profiling tools"

LICENSE = "MIT"

inherit packagegroup


PACKAGES = "\
    packagegroup-rdk-profiling \
    "

#Profiling tools
RDEPENDS_packagegroup-rdk-profiling = "\
  collectd \
  gperftools \
  smem \
  systemd-analyze \
  systemd-bootchart \
  lmbench \
  "
