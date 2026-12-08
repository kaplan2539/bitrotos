#!/bin/bash
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

IMGS_DIR="${1}"
if [ -z "${IMGS_DIR}" ]; then
    D="${SCRIPT_DIR}"
fi

CREATE_UENV_TXT="${SCRIPT_DIR}"/create_uenv_txt.sh
[ ! -x "${CREATE_UENV_TXT}" ] && echo "ERROR: ${CREATE_UENV_TXT} not found" && exit 1
echo "CREATE_UENV_TXT=${CREATE_UENV_TXT}"

SUNXI_FEL="$(command -v sunxi-fel)" # prefer host sunxi-fel tool
if [ -z "${SUNXI_FEL}" ]; then
  SUNXI_FEL="${SCRIPT_DIR}/../host/bin/sunxi-fel"
fi
[ ! -x "${SUNXI_FEL}" ] && echo "ERROR: sunxi-fel not found" && exit 1 
echo "SUNXI_FEL=${SUNXI_FEL}"

U_BOOT_SUNXI_WITH_SPL="${D}/u-boot-sunxi-with-spl.bin"
UENV_TXT="${D}/uenv.txt"
SUNXI_SPL_BIN_HYNIX_NAND="${D}/sunxi-spl.bin.hynix.nand"
SUNXI_SPL_BIN_TOSHIBA_NAND="${D}/sunxi-spl.bin.toshiba.nand"
U_BOOT_BIN_NAND="${D}/u-boot.bin.nand"
ROOTFS_UBIFS="${D}/rootfs.ubifs"

ROOTFS_UBIFS_SIZE=$(stat -c%s "${ROOTFS_UBIFS}")
ROOTFS_UBIFS_SIZE=$(printf "0x%x" ${ROOTFS_UBIFS_SIZE}) 

"${CREATE_UENV_TXT}" "${D}" >"${UENV_TXT}"

echo "# please connect CHIP with FEL-pin pulled low"
while ! ${SUNXI_FEL} ver >/dev/null 2>&1; do sleep 0.5; done

${SUNXI_FEL} -v -p \
    uboot "${U_BOOT_SUNXI_WITH_SPL}" \
    write 0x42000000 "${UENV_TXT}" \
    write 0x43000000 "${SUNXI_SPL_BIN_HYNIX_NAND}" \
    write 0x44000000 "${SUNXI_SPL_BIN_TOSHIBA_NAND}" \
    write 0x45000000 "${U_BOOT_BIN_NAND}" \
    write 0x50000000 "${ROOTFS_UBIFS}"

echo "# flashing..."
while ! ${SUNXI_FEL} ver >/dev/null 2>&1; do sleep 0.5; done
echo "# done!"
echo 
echo "# please pull FEL pin high (remove cable connected to GND) and power-cycle CHIP"

