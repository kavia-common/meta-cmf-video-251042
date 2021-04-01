inherit coverity
#Common package config for all accelerator and rpi devices
PACKAGECONFIG_remove =  "hdmiinput activitymonitor stateobserver avinput"
PACKAGECONFIG_append =  " ${@bb.utils.contains('DISTRO_FEATURES', 'wifi',              ' wifimanager', ' ', d)} "
PACKAGECONFIG_append =  " deviceinfo playerinfo displayinfo usbaccess"

