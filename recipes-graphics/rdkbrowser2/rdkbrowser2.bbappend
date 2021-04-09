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
