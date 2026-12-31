SUMMARY = "USB Gadget CDC initialization"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = " \
    file://usb-gadget-setup.sh \
    file://usb-gadget-setup.service \
"

inherit systemd

SYSTEMD_SERVICE:${PN} = "usb-gadget.service"
SYSTEMD_AUTO_ENABLE = "enable"

do_install() {
    install -d ${D}${sbindir}
    install -m 0755 ${WORKDIR}/usb-gadget-setup.sh ${D}${sbindir}/usb-gadget.sh

    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/usb-gadget-setup.service ${D}${systemd_system_unitdir}/usb-gadget.service

    # Генерируем файл окружения из переменных рецепта
    install -d ${D}${sysconfdir}/default
    cat <<EOF > ${D}${sysconfdir}/default/usb-gadget
GADGET_VID="${GADGET_VID}"
GADGET_PID="${GADGET_PID}"
GADGET_MANUFACTURER="${GADGET_MANUFACTURER}"
GADGET_PRODUCT="${GADGET_PRODUCT}"
GADGET_SERIAL="${GADGET_SERIAL}"
GADGET_UDC="${GADGET_UDC}"
EOF
}

FILES:${PN} = " \
    ${sbindir}/usb-gadget.sh \
    ${systemd_system_unitdir}/usb-gadget.service \
    ${sysconfdir}/default/usb-gadget \
"

