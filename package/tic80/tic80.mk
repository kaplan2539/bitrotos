################################################################################
# tic80 — target variant
################################################################################

TIC80_VERSION = v1.1.2837
TIC80_SITE = https://github.com/nesbox/TIC-80.git
TIC80_SITE_METHOD = git
TIC80_GIT_SUBMODULES = YES
TIC80_LICENSE = MIT
TIC80_LICENSE_FILES = LICENSE
TIC80_DEPENDENCIES = sdl2 zlib libcurl
TIC80_SUPPORTS_IN_SOURCE_BUILD = NO

TIC80_CONF_OPTS = \
	-DBUILD_SDL=ON \
	-DBUILD_SDLGPU=OFF \
	-DBUILD_LIBRETRO=OFF \
	-DBUILD_STATIC=ON \
	-DBUILD_SHARED_LIBS=OFF \
	-DBUILD_WITH_ALL=OFF \
	-DBUILD_WITH_LUA=ON \
	-DBUILD_WITH_MRUBY=OFF \
	-DBUILD_WITH_MOON=OFF \
	-DBUILD_WITH_JANET=OFF \
	-DBUILD_WITH_JS=OFF \
	-DBUILD_WITH_JANET=OFF \
	-DBUILD_WITH_WREN=OFF \
	-DBUILD_WITH_SQUIRREL=OFF \
	-DBUILD_WITH_PYTHON=OFF \
	-DBUILD_WITH_SCHEME=OFF \
	-DBUILD_WITH_WASM=OFF \
	-DBUILD_WITH_ZLIB=ON \
	-DBUILD_DEMO_CARTS=OFF \
	-DCMAKE_BUILD_TYPE=Release \
	-DSDL_STATIC=ON \
	-DSDL_SHARED=OFF \
	-DSDL_KMSDRM=ON \
	-DSDL_X11=OFF \
	-DSDL_WAYLAND=OFF \
	-DSDL_OPENGLES=ON \
	-DSDL_OPENGL=OFF \
	-DSDL_ALSA=ON \
	-DSDL_ALSA_SHARED=ON \
	-DSDL_USE_LIBUDEV=ON \

#define TIC80_FIX_SDL2_STATIC_LINK
#	find $(@D) -name CMakeLists.txt -exec \
#		sed -i 's/SDL2-static/SDL2/g; s/SDL2::SDL2-static/SDL2::SDL2/g' {} +
#endef
#TIC80_POST_PATCH_HOOKS += TIC80_FIX_SDL2_STATIC_LINK

#define TIC80_OVERRIDE_TOOLS_WITH_HOST
#        mkdir -p $(@D)/buildroot-build/bin
#	cp -f $(HOST_DIR)/bin/tic80-prj2cart $(@D)/buildroot-build/bin/prj2cart
# 	cp -f $(HOST_DIR)/bin/tic80-bin2txt $(@D)/buildroot-build/bin/bin2txt
# 	touch $(@D)/buildroot-build/bin/prj2cart $(@D)/buildroot-build/bin/bin2txt
#endef
#TIC80_PRE_BUILD_HOOKS += TIC80_OVERRIDE_TOOLS_WITH_HOST

$(eval $(cmake-package))

