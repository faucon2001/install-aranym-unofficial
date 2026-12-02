#!/bin/bash
# Version Beta 3 #

# Install Aranym Unofficial
install-aranym () {
  clear
  wget https://github.com/rmahlert/aranym-development/releases/download/v1.2.0-unofficial-beta3/aranym-1.2.0-unofficial-beta3-rpi-arm64.deb
  dpkg -i aranym-1.2.0-unofficial-beta3-rpi-arm64.deb
  rm aranym-1.2.0-unofficial-beta3-rpi-arm64.deb
  
  if [ ! -f /h/.system/start_std.original ]; then
    cp /h/.system/start_std.sh /h/.system/start_std.original
  fi

  cp start_std.sh /h/.system
  
  cp aranym-unofficial-jit-fpu.cfg /h/.system/aranym

  reboot
}

# Restore Aranym original
restore-original () {
  clear
  if [ -f /h/.system/start_std.original ]; then
    cp /h/.system/start_std.sh /h/.system/start_std.aranym-unofficial
    cp /h/.system/start_std.original /h/.system/start_std.sh
  fi
  reboot
}

# Main Menu
clear
option=$( dialog --stdout --menu "Aranym Unofficial " 0 0 0 \
                1 "Install Aranym Unofficial"               \
                2 "Restore Aranym Original")

case $option in
        1)
        install-aranym;;
        2)
        restore-original;;
esac

exit 0
