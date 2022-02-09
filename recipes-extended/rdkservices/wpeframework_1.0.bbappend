require thunder-override.inc

FILESEXTRAPATHS_prepend := "${THISDIR}/rdkservices:"

#Temporary fix, need to remove this patch when thunder srcrev updated
SRC_URI += "file://0005-RDK-33247-ProcessContainers-PID-fix.patch"
