#
# ============================================================================
# RDK MANAGEMENT, LLC CONFIDENTIAL AND PROPRIETARY
# ============================================================================
# This file (and its contents) are the intellectual property of RDK Management, LLC.
# It may not be used, copied, distributed or otherwise  disclosed in whole or in
# part without the express written permission of RDK Management, LLC.
# ============================================================================
# Copyright (c) 2017 RDK Management, LLC. All rights reserved.
# ============================================================================
#
BBMASK .= "|meta-rdk-video/recipes-extended/closedcaption/closedcaption-hal-noop_git.bb"
BBMASK .= "|meta-cmf-video/recipes-extended/closedcaption/closedcaption-hal-noop_git.bbappend"

BBMASK .= "|meta-rdk-video/recipes-extended/gst-svp-ext/"
BBMASK .= "|meta-cmf-video/recipes-extended/gst-svp-ext/"

BBMASK .= "|meta-rdk-video/recipes-extended/rdk-nodejs/"
BBMASK .= "|meta-cmf-video/recipes-extended/rdk-nodejs/"

BBMASK .= "|meta-rdk-video/recipes-qt/sec-api/"
BBMASK .= "|meta-cmf-video/recipes-qt/sec-api/"

BBMASK .= "|meta-rdk-video/recipes-raspberrypi/"
BBMASK .= "|meta-cmf-video/recipes-raspberrypi/"

BBMASK .= "|meta-rdk-broadband/"
BBMASK .= "|meta-cmf-broadband/"

BBMASK .= "|meta-rdk-ext/recipes-extended/jquery/"
BBMASK .= "|meta-cmf/recipes-extended/jquery/"

BBMASK .= "|meta-wpe/recipes-graphics/libepoxy/"
BBMASK .= "|meta-wpe/recipes-multimedia/libopus/"
