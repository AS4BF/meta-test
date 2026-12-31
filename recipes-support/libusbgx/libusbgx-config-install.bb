SUMMARY = "USB Gadget Configuration Files for ${MACHINE}"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COREBASE}/meta/COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"

SRC_URI = "file://${MACHINE}/"

RPROVIDES:${PN} += "libusbgx-config"
RREPLACES:${PN} += "libusbgx-config"
RCONFLICTS:${PN} += "libusbgx-config"

do_install() {
    install -d ${D}${sysconfdir}/usbgx
    install -m 0644 ${UNPACKDIR}/${MACHINE}/*.schema ${D}${sysconfdir}/usbgx/

    install -d ${D}${sysconfdir}/default
    install -m 0644 ${UNPACKDIR}/${MACHINE}/usbgx ${D}${sysconfdir}/default/usbgx
}
