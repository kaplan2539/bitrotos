#!/bin/bash
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

IMGS_DIR="${1}"
if [ -z "${IMGS_DIR}" ]; then
    D="${SCRIPT_DIR}"
fi

SUNXI_FEL="$(command -v sunxi-fel)" # prefer host sunxi-fel tool
if [ -z "${SUNXI_FEL}" ]; then
  SUNXI_FEL="${SCRIPT_DIR}/../host/bin/sunxi-fel"
fi
[ ! -x "${SUNXI_FEL}" ] && echo "ERROR: sunxi-fel not found" && exit 1 
echo "SUNXI_FEL=${SUNXI_FEL}"

U_BOOT_SUNXI_WITH_SPL="${D}/u-boot-sunxi-with-spl.bin"
UENV_TXT="${D}/uenv.txt"
ROOTFS="${D}/rootfs.cpio.uboot"
ZIMAGE="${D}/zImage"
DTB="${D}/sun5i-r8-chip.dtb"

cat <<EOF >"${UENV_TXT}"
#=uEnv
bootdelay=2
bootcmd=bootz 0x43000000 0x50000000 0x44000000
EOF

echo "# please connect CHIP with FEL-pin pulled low"
while ! ${SUNXI_FEL} ver >/dev/null 2>&1; do sleep 0.5; done

${SUNXI_FEL} -v -p \
    uboot "${U_BOOT_SUNXI_WITH_SPL}" \
    write 0x42000000 "${UENV_TXT}" \
    write 0x43000000 "${ZIMAGE}" \
    write 0x44000000 "${DTB}" \
    write 0x50000000 "${ROOTFS}"

echo "# booting..."
