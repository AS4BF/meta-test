FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
INITSCRIPT_PARAMS:${PN}-sshd = "stop 20 0 1 2 3 4 5 6 ."

SRC_URI += " \
    file://ssh_host_ed25519_key \
    file://ssh_host_ed25519_key.pub \
    file://ssh_host_rsa_key \
    file://ssh_host_rsa_key.pub \
    file://authorized_keys \
    file://sshd_config \
"

do_install:append () {
    install -d -m 0755 ${D}${sysconfdir}/ssh/dev_keys
    install -d -m 0700 ${D}/home/root/.ssh

    install -m 0600 ${WORKDIR}/ssh_host_ed25519_key ${D}${sysconfdir}/ssh/dev_keys/
    install -m 0644 ${WORKDIR}/ssh_host_ed25519_key.pub ${D}${sysconfdir}/ssh/dev_keys/
    install -m 0600 ${WORKDIR}/ssh_host_rsa_key ${D}${sysconfdir}/ssh/dev_keys/
    install -m 0644 ${WORKDIR}/ssh_host_rsa_key.pub ${D}${sysconfdir}/ssh/dev_keys/

    install -m 0644 ${WORKDIR}/sshd_config ${D}${sysconfdir}/ssh/sshd_config
    install -m 0600 ${WORKDIR}/authorized_keys ${D}/home/root/.ssh/authorized_keys
}

FILES:${PN}-sshd += " \
    ${sysconfdir}/ssh/dev_keys \
    /home/root/.ssh \
"
