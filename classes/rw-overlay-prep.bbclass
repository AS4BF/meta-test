
IMAGE_FSTYPES:append = " wic"
WKS_FILE ?= "overlay-container.wks"
WIC_CREATE_EXTRA_ARGS ?= "--no-fstab-update"


RW_PARTION ?= "${WORKDIR}/rw_rootfs"

CONTAINER_CONFIG_FILE ?= " "
do_prepare_rw_dir[file-deps] += "${CONTAINER_CONFIG_FILE}"

python () {
    d.delVarFlag("do_fetch", "noexec")
    d.delVarFlag("do_unpack", "noexec")
}

fakeroot do_prepare_rw_dir () {
    rm -rf "${RW_PARTION}"
    mkdir -p "${RW_PARTION}/lower"
    mkdir -p "${RW_PARTION}/upper"
    mkdir -p "${RW_PARTION}/work"
    mkdir -p "${RW_PARTION}/merged"
    mkdir -p "${RW_PARTION}/exits"
    chmod 700 "${RW_PARTION}/upper"
    chmod 700 "${RW_PARTION}/work"
    chmod 700 "${RW_PARTION}/lower"
    chmod 700 "${RW_PARTION}/merged"
    chmod 700 "${RW_PARTION}/exits"

    if [ -n "${CONTAINER_CONFIG_FILE}" ]; then 
        if [ -f "${CONTAINER_CONFIG_FILE}" ]; then 
            install -m 0400 "${CONTAINER_CONFIG_FILE}" "${RW_PARTION}/config.json"
        else
            bbfatal "container config file not found in: ${CONTAINER_CONFIG_FILE}"
        fi
    fi

    chown -R root:root "${RW_PARTION}"
}

addtask prepare_rw_dir after do_rootfs before do_image_wic
WICVARS:append = " RW_PARTION"
