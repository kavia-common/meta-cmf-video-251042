SRC_URI_remove = "git://${RDK_GIT}/rdk/components/generic/injectedbundle/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/injectedbundle;protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH}"

inherit coverity

EXTRA_OECMAKE += "-DENABLE_SECURITY_TOKEN=0"
