SUMMARY = "A cmdline test image"
LICENSE = "MIT"

inherit test-image
inherit image_types_wic

IMAGE_FEATURES += "read-only-rootfs"
IMAGE_INSTALL += " \
    packagegroup-core-boot \
    packagegroup-core-full-cmdline \
    packagegroup-periphery-tools \
    libdrm \
    libmali \
    weston \
    weston-init \
    weston-examples \
    wayland \
"

IMAGE_FSTYPES += "wic"
WKS_FILE = "rockchip-gptdisk.wks.in"

RK_ROOTDEV_UUID ?= "614e0000-0000-4b53-8000-1d28000054a9"

RK_ROOTFS_TYPE ?= "ext4"
RK_ROOTFS_EXTRAOPTS ?= "-F -i 8192 -b 4096"

WKS_FILE_DEPENDS += "u-boot-rockchip"
WKS_FILE_DEPENDS:append = " e2fsprogs-native"
