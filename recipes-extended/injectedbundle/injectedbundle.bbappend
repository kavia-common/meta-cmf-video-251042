inherit coverity

EXTRA_OECMAKE_append_ipclient = " -DENABLE_IPSTB=ON"

DEPENDS_remove_ipclient = "xupnp"
