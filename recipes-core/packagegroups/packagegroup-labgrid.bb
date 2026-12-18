
PACKAGE_ARCH = "${MACHINE_ARCH}"

inherit packagegroup

RDEPENDS:${PN}-ssh = "openssh"

RDEPENDS:${PN}-tools = "python3-labgrid python3-supervisor"

RRECOMMENDS:${PN}-tools = " \
    python3-aiohttp-json-rpc \
    python3-grpcio-channelz \
    python3-grpcio-reflection \
    python3-janus \
    python3-labgrid \
    python3-lxa-iobus \
    python3-powerrelay \
    python3-pyserial-java \
    python3-pyserial-osx \
    python3-pyserial-win32 \
    python3-pyserial-tools \
    python3-pyserial \
    python3-usbmuxctl \
    python3-usbsdmux \
    sispmctl \
"
