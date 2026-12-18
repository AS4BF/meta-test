SUMMARY = "A ssh-only image for running on Android as a container"
LICENSE = "MIT"

inherit test-image
inherit rw-overlay-prep

CONTAINER_CONFIG_FILE = "${THISDIR}/files/android-container-config.json"

IMAGE_FEATURES += "read-only-rootfs"
IMAGE_FEATURES += "supervisor"
IMAGE_INSTALL += " \
    packagegroup-core-boot \
    packagegroup-core-full-cmdline \
    packagegroup-periphery-tools \
"

USERADD_SHELL = "/bin/bash"

IMAGE_FSTYPES ?= "wic"
