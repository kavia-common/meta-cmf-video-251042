SUMMARY = "Custom package group for rdk profiling tools"

LICENSE = "RDK"

inherit packagegroup


PACKAGES = "\
    packagegroup-rdk-profiling \
    "

#Profiling tools
RDEPENDS_packagegroup-rdk-profiling = "\
  collectd \
  gperftools \
  smem \   
  "

