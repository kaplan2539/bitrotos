################################################################################
#
# usb_gadget_network
#
################################################################################
USB_GADGET_NETWORK_VERSION = 0.1
USB_GADGET_NETWORK_SITE = $(BR2_EXTERNAL)/package/usb_gadget_network/files
USB_GADGET_NETWORK_SITE_METHOD = local
USB_GADGET_NETWORK_LICENSE = MIT

define USB_GADGET_NETWORK_INSTALL_TARGET_CMDS
    $(INSTALL) -D -m 700 $(@D)/etc/init.d/S34_usb_gadget_network $(TARGET_DIR)/etc/init.d/
    $(INSTALL) -D -m 644 $(@D)/etc/dnsmasq.conf $(TARGET_DIR)/etc/
    $(INSTALL) -d -m 755 $(TARGET_DIR)/etc/network
    $(INSTALL) -D -m 644 $(@D)/etc/network/interfaces $(TARGET_DIR)/etc/network
endef

ifeq ($(BR2_PACKAGE_USB_GADGET_NETWORK_OVERWRITE_DHCPCD),y)
USB_GADGET_NETWORK_DEPENDENCIES += dhcpcd

define USB_GADGET_NETWORK_INSTALL_DHCPCD_CONF
        $(INSTALL) -D -m 0644 $(@D)/etc/dhcpcd.conf $(TARGET_DIR)/etc/dhcpcd.conf
endef

USB_GADGET_NETWORK_POST_INSTALL_TARGET_HOOKS += USB_GADGET_NETWORK_INSTALL_DHCPCD_CONF
endif

$(eval $(generic-package))
