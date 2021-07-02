inherit coverity

EXTRA_OECMAKE_append = "${@bb.utils.contains("DISTRO_FEATURES", "ipclient", "-DENABLE_IPSTB=ON", "", d)}"

DEPENDS_remove = "${@bb.utils.contains('DISTRO_FEATURES', 'ipclient', 'xupnp', '', d)} "
