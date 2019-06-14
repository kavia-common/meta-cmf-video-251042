SRC_URI_remove = "${RDK_GENERIC_ROOT_GIT}/rdkbrowser2/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/rdkbrowser2;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

DEPENDS += "rdk-logger"

inherit coverity

do_compile_prepend () {
   setup_cond_env
   if [ -z "$BUILD_RDKBROWSERTEST" -o -z "$BUILD_RDKBROWSERTEST_ONLY" ]; then
      oe_runmake -C ${S} -f Makefile_${BROWSER} clean
   fi
   if [ "$BUILD_RDKBROWSERTEST" ]; then
      oe_runmake -C ${S} -f Makefile_test clean
   fi
}
