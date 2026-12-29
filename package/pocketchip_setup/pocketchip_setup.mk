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
    $(INSTALL) -d -m 755 $(TARGET_DIR)/var/lib/profile.d
    $(INSTALL) -D -m 755 $(@D)/etc/profile.d/sdl_env.sh $(TARGET_DIR)/etc/profile.d/
    $(INSTALL) -d -m 755 $(TARGET_DIR)/var/lib/alsa
    $(INSTALL) -D -m 644 $(@D)/var/lib/alsa/asound.state $(TARGET_DIR)/var/lib/alsa/
    $(INSTALL) -D -m 644 $(@D)/etc/pocketchip.keymap $(TARGET_DIR)/etc/
    $(INSTALL) -D -m 755 $(@D)/bin/powerbutton.sh $(TARGET_DIR)/bin/
    $(INSTALL) -D -m 755 $(@D)/etc/init.d/S10alsactl $(TARGET_DIR)/etc/init.d/
    $(INSTALL) -D -m 755 $(@D)/etc/init.d/S20loadkeys $(TARGET_DIR)/etc/init.d/
    $(INSTALL) -D -m 755 $(@D)/etc/init.d/S90powerbutton $(TARGET_DIR)/etc/init.d/
    $(INSTALL) -D -m 755 $(@D)/etc/init.d/S99getty $(TARGET_DIR)/etc/init.d/
endef

$(eval $(generic-package))
