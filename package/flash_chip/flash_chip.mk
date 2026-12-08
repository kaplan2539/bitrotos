################################################################################
#
# usb_gadget_network
#
################################################################################
FLASH_CHIP_VERSION = 0.1
FLASH_CHIP_SITE = $(BR2_EXTERNAL)/package/flash_chip
FLASH_CHIP_SITE_METHOD = local
FLASH_CHIP_LICENSE = MIT
FLASH_CHIP_INSTALL_IMAGES = YES

define FLASH_CHIP_INSTALL_IMAGES_CMDS
	$(INSTALL) -D -m 755 $(@D)/flash.sh $(BINARIES_DIR)/flash.sh
	$(INSTALL) -D -m 755 $(@D)/boot.sh $(BINARIES_DIR)/boot.sh
	$(INSTALL) -D -m 755 $(@D)/create_uenv_txt.sh $(BINARIES_DIR)/create_uenv_txt.sh
endef

$(eval $(generic-package))
