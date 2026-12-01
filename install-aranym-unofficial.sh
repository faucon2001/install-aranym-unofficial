#!/bin/bash
# Version Beta 3 #

mkdir ~/aranym-unofficial
cd ~/aranym-unofficial
wget https://github.com/rmahlert/aranym-development/releases/download/v1.2.0-unofficial-beta3/aranym-1.2.0-unofficial-beta3-rpi-arm64.deb
dpkg -i aranym-1.2.0-unofficial-beta3-rpi-arm64.deb

cd /h/.system
mv start_std.sh start_std.bak
wget start_std.sh

cd /h/.system/aranym
wget https://github.com/faucon2001/install-aranym-unofficial/blob/main/aranym-unofficial-jit-fpu.cfg

exit 0
