FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += " \
    file://0001-add-pretech-h3576.patch \
    file://pretech-h3576.dts \
    file://disable-vendor-storage.cfg \
"

do_configure:prepend() {
	cp ${WORKDIR}/pretech-h3576.dts ${S}/arch/arm64/boot/dts/rockchip/
}
