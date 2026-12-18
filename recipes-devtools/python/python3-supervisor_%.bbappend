FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += " \
	file://sshd.conf \
	file://supervisor-entrypoint.sh \
"

RDEPENDS:${PN} += " \
	openssh-sshd \
	openssh-keygen \
	python3-modules \
	python3-setuptools \
	python3-pyserial \
"

do_install:append(){
    install -d ${D}${sysconfdir}/supervisor.d
    install -d ${D}${sbindir}
    sed -i 's|^files = .*|files = ${sysconfdir}/supervisor.d/*.conf|' ${D}${sysconfdir}/supervisor/supervisord.conf
    install -m 0644 ${WORKDIR}/sshd.conf ${D}${sysconfdir}/supervisor.d/sshd.conf
    install -m 0755 ${WORKDIR}/supervisor-entrypoint.sh ${D}${sbindir}/entrypoint.sh
}

FILES:${PN} += "${sysconfdir}/supervisor.d/sshd.conf"
FILES:${PN} += "${sbindir}/entrypoint.sh"
