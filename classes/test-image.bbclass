FEATURE_PACKAGES_supervisor = "python3-supervisor"

CORE_IMAGE_BASE_INSTALL = 'packagegroup-labgrid'

CORE_IMAGE_EXTRA_INSTALL ?= ""

IMAGE_INSTALL ?= "${CORE_IMAGE_BASE_INSTALL}"

inherit image
