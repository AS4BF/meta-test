#!/bin/sh
set -e

[ -f /etc/default/usb-gadget ] && . /etc/default/usb-gadget

UDC="/sys/class/udc/${GADGET_UDC}"
CONFIG="/sys/kernel/config/${GADGET_SETUP_DIR}"

VID="${GADGET_VID}"
PID="${GADGET_PID}"

BCD_DEVICE="${GADGET_DEVICE}"
BCD_USB="${GADGET_USB}"

MANUFACTURER="${GADGET_MANUFACTURER}"
PRODUCT="${GADGET_PRODUCT}"
SERIAL="${GADGET_SERIAL}"

CDC="${GADGET_CDC}"
MAX_POWER="${GADGET_MAX_POWER}"

case "$1" in start)
		mountpoint -q /sys/kernel/config || mount -t configfs none /sys/kernel/config

		mkdir -p "$CONFIG"
		cd "$CONFIG"

		echo "$VID" > idVendor
		echo "$PID" > idProduct
		echo "$BCD_DEVICE" > bcdDevice
		echo "$BCD_USB" > bcdUSB

		mkdir -p strings/0x409
		echo "$SERIAL" > strings/0x409/serialnumber
		echo "$MANUFACTURER" > strings/0x409/manufacturer
		echo "$PRODUCT" > strings/0x409/product

		mkdir "functions/${CDC,,}.usb0"
		mkdir -p configs/c.1/strings/0x409
		echo "CDC ${CDC^^}" > configs/c.1/strings/0x409/configuration
		echo "$MAX_POWER" > configs/c.1/MaxPower
		ln -s "functions/${CDC,,}.usb0" "configs/c.1/"

		if [ -n "$UDC" ]; then
				echo "$UDC" > UDC
		else
				echo "No ${UDC} found!" >&2
				exit 1
		fi
		;;
