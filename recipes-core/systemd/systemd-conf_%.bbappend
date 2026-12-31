FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://20-usb0.network"

do_install:append() {
    install -d ${D}${sysconfdir}/systemd/network
    install -m 0644 ${UNPACKDIR}/20-usb0.network ${D}${sysconfdir}/systemd/network/
}

FILES:${PN} += "${sysconfdir}/systemd/network/20-usb0.network"
