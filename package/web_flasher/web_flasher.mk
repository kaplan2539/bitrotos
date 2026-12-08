################################################################################
# web_flasher — target variant
################################################################################

WEB_FLASHER_VERSION = v0.0.2
WEB_FLASHER_SITE = https://github.com/kaplan2539/sunxi-fel.js.git
WEB_FLASHER_SITE_METHOD = git
WEB_FLASHER_LICENSE = GPL2
WEB_FLASHER_LICENSE_FILES = LICENSE.md
WEB_FLASHER_INSTALL_IMAGES = YES

define WEB_FLASHER_INSTALL_IMAGES_CMDS
    $(INSTALL) -D -m 644 $(@D)/index.html $(BINARIES_DIR)/
    $(INSTALL) -D -m 644 $(@D)/soc_info.js $(BINARIES_DIR)/
    $(INSTALL) -D -m 644 $(@D)/log.js $(BINARIES_DIR)/
    $(INSTALL) -D -m 644 $(@D)/fel-to-spl-thunk.js $(BINARIES_DIR)/
    $(INSTALL) -D -m 644 $(@D)/fel_lib.js $(BINARIES_DIR)/
    $(INSTALL) -D -m 644 $(@D)/fel.js $(BINARIES_DIR)/
    $(INSTALL) -D -m 644 $(@D)/crc32.js $(BINARIES_DIR)/
    $(INSTALL) -D -m 644 $(@D)/ui.js $(BINARIES_DIR)/
    $(INSTALL) -D -m 644 $(@D)/manifest.json $(BINARIES_DIR)/
endef

$(eval $(generic-package))
