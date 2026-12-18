#FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SUMMARY = "A ssh-only image for running on Android as a container"
LICENSE = "MIT"

inherit test-image

IMAGE_FEATURES += "read-only-rootfs"
IMAGE_INSTALL += " \
    packagegroup-core-boot \
    packagegroup-core-full-cmdline \
    packagegroup-periphery-tools \
"

IMAGE_FSTYPES += "wic"
WKS_FILE = "generic-gptdisk.wks.in"

RK_ROOTDEV_UUID ?= "614e0000-0000-4b53-8000-1d28000054a9"

RK_ROOTFS_TYPE ?= "ext4"
RK_ROOTFS_EXTRAOPTS ?= "-F -i 8192 -b 4096"

WKS_FILE_DEPENDS += "u-boot-rockchip"

#IMAGE_BOOT_FILES += " \
#    Image;Image \
#    pretech-h3576.dtb;pretech-h3576.dtb \
#    extlinux.conf;extlinux/extlinux.conf \
#"
