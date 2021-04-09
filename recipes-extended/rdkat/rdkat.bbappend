inherit coverity

do_compile_prepend () {
        oe_runmake -C ${S} -f Makefile clean
}
