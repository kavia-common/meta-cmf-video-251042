DEPENDS_hybrid += "rfc wdmp-c gupnp gnutls libgpg-error"
CFLAGS_hybrid += " -I${PKG_CONFIG_SYSROOT_DIR}/$(includedir)/wdmp-c"
LDFLAGS_hybrid += "-lrfcapi"

DEPENDS_client += "rfc wdmp-c gupnp gnutls libgpg-error"
CFLAGS_client += " -I${PKG_CONFIG_SYSROOT_DIR}/$(includedir)/wdmp-c"
LDFLAGS_client += "-lrfcapi"
