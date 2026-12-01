#!/bin/bash
# Version Beta 3 #

# Install Aranym Unofficial
install-aranym () {

  mkdir /home/pi/aranym-unofficial
  cd /home/pi/aranym-unofficial
  wget https://github.com/rmahlert/aranym-development/releases/download/v1.2.0-unofficial-beta3/aranym-1.2.0-unofficial-beta3-rpi-arm64.deb
  dpkg -i aranym-1.2.0-unofficial-beta3-rpi-arm64.deb
  rm aranym-1.2.0-unofficial-beta3-rpi-arm64.deb
  
  cd /h/.system
  if [ ! -f /h/.system/start_std.original ]; then
    mv start_std.sh start_std.original
  fi

  wget https://github.com/faucon2001/install-aranym-unofficial/blob/main/start_std.sh
  chmod +x start_std.sh

  cd /h/.system/aranym
  wget https://github.com/faucon2001/install-aranym-unofficial/blob/main/aranym-unofficial-jit-fpu.cfg

  cd /home/pi
  rm -r /home/pi/aranym-unofficial

  reboot
}

# Restore Aranym original
restore-original () {
  cd /h/.system
  mv start_std.original start_std.sh
  chmod +x start_std.sh
  rm /h/.system/aranym/aranym-unofficial-jit-fpu.cfg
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
