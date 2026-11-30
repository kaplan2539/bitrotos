################################################################################
#
# pocketchip_setup
#
################################################################################
POCKETCHIP_SETUP_VERSION = 0.1
POCKETCHIP_SETUP_SITE = $(BR2_EXTERNAL)/package/pocketchip_setup/files
POCKETCHIP_SETUP_SITE_METHOD = local
POCKETCHIP_SETUP_LICENSE = MIT

define POCKETCHIP_SETUP_INSTALL_TARGET_CMDS
    $(INSTALL) -D -m 644 $(@D)/etc/pocketchip.keymap $(TARGET_DIR)/etc/
    $(INSTALL) -D -m 755 $(@D)/etc/init.d/S20_loadkeys $(TARGET_DIR)/etc/init.d/
    $(INSTALL) -D -m 755 $(@D)/etc/init.d/S25_getty $(TARGET_DIR)/etc/init.d/
endef

$(eval $(generic-package))
