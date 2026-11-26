################################################################################
#
# wifi_cli
#
################################################################################
WIFI_CLI_VERSION = 0.1
WIFI_CLI_SITE = $(BR2_EXTERNAL)/package/wifi_cli/files
WIFI_CLI_SITE_METHOD = local
WIFI_CLI_LICENSE = MIT

define WIFI_CLI_INSTALL_TARGET_CMDS
    $(INSTALL) -d -m 755 $(TARGET_DIR)/etc/modules-load.d
    $(INSTALL) -D -m 644 $(@D)/etc/modules-load.d/r8723bs.conf $(TARGET_DIR)/etc/modules-load.d/
    $(INSTALL) -D -m 755 $(@D)/etc/init.d/S35wpa_supplicant $(TARGET_DIR)/etc/init.d/
    $(INSTALL) -D -m 644 $(@D)/etc/wpa_supplicant.conf $(TARGET_DIR)/etc/
    $(INSTALL) -D -m 755 $(@D)/usr/sbin/wifi $(TARGET_DIR)/usr/sbin/
endef

$(eval $(generic-package))
