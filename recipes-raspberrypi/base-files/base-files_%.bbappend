
do_install_append_rpi () {
        cat >> ${D}${sysconfdir}/profile <<EOF
export LD_PRELOAD=/usr/lib/libopenmaxil.so:/usr/lib/libwayland-client.so.0
export WAYLAND_DISPLAY=WPE
export XDG_RUNTIME_DIR=/run
export PLAYERSINKBIN_USE_WESTEROSSINK=1
EOF
}
