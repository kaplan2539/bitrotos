#!/bin/bash

# Environment variables passed in from buildroot:
# BR2_CONFIG, HOST_DIR, STAGING_DIR, TARGET_DIR, BUILD_DIR, BINARIES_DIR and BASE_DIR.

echo "##############################################################################"
echo "## $0 "
echo "##############################################################################"

echo "# \$1 = $1"
echo "# \$2 = $2"

IFS=", " read -r -a EXTRA_ARGS <<< "$2"

echo "# BR2_CONFIG=$BR2_CONFIG"
echo "# BR2_EXTERNAL=$BR2_EXTERNAL"
echo "# HOST_DIR=$HOST_DIR"
echo "# STAGING_DIR=$STAGING_DIR"
echo "# TARGET_DIR=$TARGET_DIR"
echo "# BUILD_DIR=$BUILD_DIR"
echo "# BINARIES_DIR=$BINARIES_DIR"
echo "# BASE_DIR=$BASE_DIR"

ROOT_DIR="${BR2_EXTERNAL}"

# Read U-Boot version and config file from the Buildroot configuration
UBOOT_VER="$(sed -n -e 's/BR2_TARGET_UBOOT_VERSION="\([^"]*\)"/\1/p' ${BR2_CONFIG})"
UBOOT_CFG="${BUILD_DIR}/uboot-${UBOOT_VER}/.config"
[ ! -f "${UBOOT_CFG}" ] && echo "ERROR: cannot find U-Boot config '${UBOOT_CFG}'" && exit 1

# Read NAND parameters from the U-Boot configuration
BLOCK_SIZE="$(sed -n -e 's/CONFIG_SYS_NAND_BLOCK_SIZE=\(.*\)/\1/p' $UBOOT_CFG)"
PAGE_SIZE="$(sed -n -e 's/CONFIG_SYS_NAND_PAGE_SIZE=\(.*\)/\1/p' $UBOOT_CFG)"

OOB_SIZE_TOSHIBA=1280
OOB_SIZE_HYNIX=1664

INPUT_SPL="${BINARIES_DIR}/sunxi-spl.bin"
OUTPUT_SPL="${BINARIES_DIR}/sunxi-spl.bin.ecc"

OUTPUT_IMAGE_HYNIX="${BINARIES_DIR}/sunxi-spl.bin.hynix.nand"
OUTPUT_IMAGE_TOSHIBA="${BINARIES_DIR}/sunxi-spl.bin.toshiba.nand"

function create_image()
{
    OUTPUT_IMAGE="${1}"
    OOB_SIZE="${2}"
    rm -rf "${OUTPUT_IMAGE}"
    for i in $(seq 1 16)
    do
            ${HOST_DIR}/bin/sunxi-nand-image-builder -s -b -c 64/1024 -u 1024 -e ${BLOCK_SIZE} -p ${PAGE_SIZE} -o ${OOB_SIZE} ${INPUT_SPL} ${OUTPUT_SPL}
            cat "${OUTPUT_SPL}" >> "${OUTPUT_IMAGE}"
    done
}

create_image "${OUTPUT_IMAGE_HYNIX}" "${OOB_SIZE_HYNIX}"
create_image "${OUTPUT_IMAGE_TOSHIBA}" "${OOB_SIZE_TOSHIBA}"

INPUT_IMAGE="${BINARIES_DIR}/u-boot.bin"
OUTPUT_IMAGE="${BINARIES_DIR}/u-boot.bin.nand"
dd if="${INPUT_IMAGE}" of="${OUTPUT_IMAGE}" bs=$(printf "%d" ${BLOCK_SIZE}) conv=sync

CREATE_UENV_TXT="${BINARIES_DIR}/create_uenv_txt.sh"
if [ -e "${CREATE_UENV_TXT}" ]; then
    "${CREATE_UENV_TXT}" "${BINARIES_DIR}" >"${BINARIES_DIR}/uenv.txt"
else
    echo "ERROR: invalid script '$CREATE_UENV_TXT' - cannot create uenv.txt"
fi
