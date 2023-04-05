FILESEXTRAPATHS_prepend := "${THISDIR}/files:"
SRC_URI += "file://ltp_executor.sh  \
            ${@bb.utils.contains('DISTRO_FEATURES', 'enable_kernel_testing', 'file://0014-TDK_Kernel_testing_syscalls.patch', '',d)} \
            ${@bb.utils.contains('DISTRO_FEATURES', 'enable_kernel_testing', 'file://0015-TDK_Time_measurement.patch', '',d)} \
	   "


do_install_append () {

    if ${@bb.utils.contains('DISTRO_FEATURES', 'enable_kernel_testing', 'true', 'false', d)}; then
        install -m 755 ${WORKDIR}/ltp_executor.sh ${D}${prefix}/
    fi
}

FILES_${PN} = "${@bb.utils.contains('DISTRO_FEATURES', 'enable_kernel_testing', \
'${prefix}/IDcheck.sh ${prefix}/bin/ltp-pan \
${prefix}/runltp ${prefix}/ver_linux ${prefix}/Version ${prefix}/ltp_executor.sh \
${prefix}/runtest/input ${prefix}/runtest/ipc  ${prefix}/runtest/syscalls \
${prefix}/scenario_groups/* ${prefix}/testcases/bin/input* \
${prefix}/testcases/bin/pipeio* ${prefix}/testcases/bin/sem* \
${prefix}/testcases/bin/llseek* ${prefix}/testcases/bin/pselect* ${prefix}/testcases/bin/select* ${prefix}/testcases/bin/fstat* \
${prefix}/testscripts/* ${prefix}/testcases/data/nm01/lib.a ${prefix}/lib/libmem.a ${prefix}/testcases/open_posix_testsuite/conformance/interfaces/access ${prefix}/testcases/bin/access* ${prefix}/testcases/bin/brk* ${prefix}/testcases/bin/clone* ${prefix}/testcases/bin/close* ${prefix}/testcases/bin/connect* ${prefix}/testcases/bin/epoll* ${prefix}/testcases/bin/write* ${prefix}/testcases/bin/setsockopt* ${prefix}/testcases/bin/read* ${prefix}/testcases/bin/poll* ${prefix}/testcases/bin/munmap* ${prefix}/testcases/bin/clock_gettime* ${prefix}/testcases/bin/clock_nanosleep* ${prefix}/testcases/bin/posix_fadvise* ${prefix}/testcases/bin/fcntl* ${prefix}/testcases/bin/futex* ${prefix}/testcases/bin/getegid* ${prefix}/testcases/bin/geteuid* ${prefix}/testcases/bin/getgid* ${prefix}/testcases/bin/getpeername* ${prefix}/testcases/bin/getpid* ${prefix}/testcases/bin/getppid* ${prefix}/testcases/bin/getrandom* ${prefix}/testcases/bin/getsockname* ${prefix}/testcases/bin/getsockopt* ${prefix}/testcases/bin/gettid* ${prefix}/testcases/bin/getuid* ${prefix}/testcases/bin/ioctl* ${prefix}/testcases/bin/lstat* ${prefix}/testcases/bin/vma* ${prefix}/testcases/bin/mtest* ${prefix}/testcases/bin/mmap* ${prefix}/testcases/bin/mmapstress* ${prefix}/testcases/bin/mprotect* ${prefix}/testcases/bin/openat* ${prefix}/testcases/bin/pipe2* ${prefix}/testcases/bin/readlink* ${prefix}/testcases/bin/recv* ${prefix}/testcases/bin/recvmsg* ${prefix}/testcases/bin/rt_sigaction* ${prefix}/testcases/bin/rt_sigprocmask* ${prefix}/testcases/bin/send* ${prefix}/testcases/bin/socket* ${prefix}/testcases/bin/sysinfo* ${prefix}/testcases/bin/tgkill* ${prefix}/testcases/bin/getrlimit* ${prefix}/testcases/bin/unlink* ${prefix}/testcases/bin/wait* ${prefix}/testcases/bin/llseek* ${prefix}/testcases/bin/pselect* ${prefix}/testcases/bin/select* ${prefix}/testcases/bin/fstat*' , \
\
'${prefix}/* ${prefix}/runtest/* ${prefix}/scenario_groups/* ${prefix}/testcases/bin/* ${prefix}/testcases/bin/*/bin/* ${prefix}/testscripts/* \
${prefix}/testcases/open_posix_testsuite/* ${prefix}/testcases/open_posix_testsuite/conformance/* ${prefix}/testcases/open_posix_testsuite/Documentation/* \
${prefix}/testcases/open_posix_testsuite/functional/* ${prefix}/testcases/open_posix_testsuite/include/* ${prefix}/testcases/open_posix_testsuite/scripts/* \
${prefix}/testcases/open_posix_testsuite/stress/* ${prefix}/testcases/open_posix_testsuite/tools/*' \
\
, d)}"
RDEPENDS_${PN}_remove = "\
        cronie \
        gdb \
   "
