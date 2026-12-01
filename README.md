
# Install Aranym Unofficial on BeePi for Raspberry Pi 4 and 5

This script installs Aranym Unofficial from Rob Mahlert ( <https://github.com/rmahlert/aranym-development> ) on BeePi for Raspberry Pi5.
This new build finally brings JIT compiler to ARM64 Raspberry Pi OS with a performance gain of up to 4 times compared to the original one.

Even though this build works fine, it is still a Beta version and I strongly recommend to install it on a separate SD card to test it, just in case.

This build runs well and way faster on the RPi5 and RPi4, but is 50% slower on a RPi3 which has also other limitations like screen resolution that can't go beyond 1024x768.
So there is no interest to test it on a RPi3.

What is working on a RPi :  
JIT CPU.  
JIT FPU.  
MIDI In and Out.  

What is not working yet :  
Audio In.   
DSP. 

## Installation procedure for RPi4 and RPi5

Download and install BeePi image for RPi5 : <https://sites.google.com/site/beebox68k/beepi>

### ***Don't use the original RPi4 image, this build needs an ARM64 bit OS ! If you try to install Aranym-unofficial on the original RPi4 image, you won't be able to boot BeePi !***

After complete BeePi installation and configuration, right click on the desktop and choose /Tools/Quit to host or ssh Beepi from another computer : `ssh pi@beepi.local`

Log in the host and download the installer :   
`wget https://github.com/faucon2001/install-aranym-unofficial/blob/main/install-aranym-unofficial.sh`

Make it executable : `chmod +x install-aranym-unofficial.sh`

And run it : `sudo ./install-aranym-unofficial.sh`

Follow screen instructions. After installation BeePi will reboot.

Report Aranym-unofficial issues to : <https://github.com/rmahlert/aranym-development/issues>
