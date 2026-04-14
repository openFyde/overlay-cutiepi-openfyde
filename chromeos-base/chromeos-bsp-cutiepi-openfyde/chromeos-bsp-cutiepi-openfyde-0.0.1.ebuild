# Copyright (c) 2024 Fyde Innovations Limited and the openFyde Authors.
# Distributed under the license specified in the root directory of this project.

EAPI="7"
inherit udev
DESCRIPTION="drivers, config files for CutiePi tablet"
HOMEPAGE="https://cutiepi.io"

LICENSE="BSD-Fyde"
SLOT="0"
KEYWORDS="*"
IUSE=""

RDEPEND="
    chromeos-base/device-appid
    chromeos-base/chromeos-bsp-rpi4-openfyde-base
"

DEPEND="${RDEPEND}"
S=${WORKDIR}

src_install() {
  # Override config.txt and cmdline.txt (both picked up by board_specific_setup.sh
  # which copies /firmware/rpi/* to the EFI boot partition)
  insinto /firmware/rpi
  doins "${FILESDIR}/kernel-config/config.txt"
  doins "${FILESDIR}/kernel-config/cmdline.txt"

  # Device tree overlay binaries
  insinto /firmware/rpi/overlays
  doins "${FILESDIR}/firmware/mpu6050-i2c5.dtbo"
  doins "${FILESDIR}/firmware/disable-hdmi2.dtbo"

  # Backlight control permissions
  udev_dorules "${FILESDIR}/udev/backlight.rules"

  # powerd preferences for backlight and power management
  insinto /usr/share/power_manager/board_specific
  doins "${FILESDIR}/powerd_prefs/"*

  # Enable camera/touchscreen/accelerometer for Android
  insinto /etc
  doins "${FILESDIR}/etc/hardware_features.xml"
}
