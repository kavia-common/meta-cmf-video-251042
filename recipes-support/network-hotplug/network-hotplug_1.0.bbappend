# UDHCPC lease is taking too much time (20s) to retrigger of failed.
do_install_append_client() {
    if [ -f ${D}${systemd_unitdir}/system/udhcpc@.service ]; then
        sed -i 's/ExecStart=\/sbin\/udhcpc -i%i/ExecStart=\/sbin\/udhcpc --timeout 1 --tryagain 5 -i%i/' ${D}${systemd_unitdir}/system/udhcpc@.service
    fi
}
