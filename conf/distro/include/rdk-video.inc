# Enabling distro related to containerization from a generic layer as this is a default security feature for all platforms
DISTRO_FEATURES_append = " DOBBY_CONTAINERS"

# Youtube 2023 migration
PREFERRED_VERSION_libcobalt ?= "23.lts.stable"
