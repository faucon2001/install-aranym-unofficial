#!/bin/bash
# Version Beta 3 #

mkdir /home/pi/aranym-unofficial
cd /home/pi/aranym-unofficial
wget https://github.com/rmahlert/aranym-development/releases/download/v1.2.0-unofficial-beta3/aranym-1.2.0-unofficial-beta3-rpi-arm64.deb
dpkg -i aranym-1.2.0-unofficial-beta3-rpi-arm64.deb

cd /h/.system
if [ ! -f /h/.system/start_std.bak ]; then
  mv start_std.sh start_std.bak
fi

wget https://github.com/faucon2001/install-aranym-unofficial/blob/main/start_std.sh
chmod +x start_std.sh

cd /h/.system/aranym
wget https://github.com/faucon2001/install-aranym-unofficial/blob/main/aranym-unofficial-jit-fpu.cfg

cd /home/pi
exit 0
