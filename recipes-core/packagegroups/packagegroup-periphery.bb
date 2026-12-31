
PACKAGE_ARCH = "${MACHINE_ARCH}"

inherit packagegroup

PACKAGES = "${PN}-tools"

RDEPENDS:${PN}-tools = " \
	usbutils \
	pciutils \
	util-linux \
	lshw \
	dmidecode \
	ethtool \
	i2c-tools \
	mtd-utils \
	smartmontools \
	hdparm \
	sysstat \
  libusbgx-examples \
  libusbgx-config-install \
  libgpiod-tools \
  iperf3 \
"
