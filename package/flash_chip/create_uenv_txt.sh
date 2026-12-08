#!/bin/bash
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

D="${1}"
if [ -z "${D}" ]; then
   D="${SCRIPT_DIR}"
fi
if [ ! -d "${D}" ]; then
   echo "ERROR: no such directory '$D'"
fi

ROOTFS_SIZE=$(stat -c '%s' "${D}/rootfs.ubifs" )
ROOTFS_SIZE="$(printf "0x%x" $ROOTFS_SIZE)"

BOOTCMD='
nand erase.chip;
if itest.b *0x1c03035 == 40; then
   echo "Toshiba NAND Detected";
   env set spl_img 0x44000000;
fi;
if itest.b *0x1c03035 == 60; then
   echo "Hynix NAND Detected";
   env set spl_img 0x43000000;
fi;
nand write.raw.noverify ${spl_img} SPL 0x100;
nand write.raw.noverify ${spl_img} SPL.backup 0x100;
nand write 0x45000000 U-Boot 0x400000;
nand write 0x45000000 U-Boot.backup 0x400000;
ubi part rootfs;
ubi createvol rootfs;
ubi writevol 0x50000000 rootfs '$ROOTFS_SIZE';
reset
'

BOOTCMD="$(echo $BOOTCMD)" # remove new lines

UENV_TXT_TPL='#=uEnv
bootdelay=0
bootcmd='$BOOTCMD'
'

echo "$UENV_TXT_TPL"
