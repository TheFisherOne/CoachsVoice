# install the base 64 bit Raspberry PI OS
Using a standard program and the raspberry PI Imager software. Note: I could not install the Lite version because it leaves out bluetooth stuff that are necessary. https://www.raspberrypi.com/software/
```
sudo apt install rpi-imager
```
- sudo ./imager_2.0.7_amd64.AppImage
- Raspberry Pi Zero 2 W
- Raspberry Pi OS (64 bit)
- SD Card Reader
- enter a unique name for each Pi like headset1, headset2, headset3
- next (have to enter some location info)
- next (have to enter a user name and password, I picked user "pro", remember the password)
- next (I entered wifi info, but eventually never used this as I hard wired it
- next (enable SSH and use password authenticiation, NO to Raspberry pi connect)
- Write => I understand

The first time it is installed in the PI and powered up it seems to take a while to initialize, this install requires access to the internet
- sleep 180
- ssh pro@headset1 (you might need to use headset1.local or headset1.localdomain or the IP address if you can figure it out from your router)
```
sudo apt update
sudo apt install bluetooth bluez bluez-tools pipewire pipewire-pulse wireplumber pipewire-audio pulseaudio-utils
#disable the on board Bluetooth and wifi controller
sudo vi /boot/firmware/config.txt
#skip to end
dtoverlay=disable-bt
dtoverlay=disable-wifi

#to set up passwordless ssh (not sure if this is needed)
##ssh-keygen -t ed25519
##(accept defaults)

# needed to stop /etc/hosts from being written over
sudo touch /etc/cloud/cloud-init.disabled

# you need to decide on the IP address of the Pi that will be running the mumble server and put it in the /etc/hosts file
sudo tee -a /etc/hosts <<EOF
192.168.0.207 mumble
EOF

# allow reboot without password so that if we detect an error a script can reboot
sudo visudo
#scroll to the end of file and add:
pro ALL=(ALL) NOPASSWD: /usr/sbin/reboot

=======
Ctrl-X y enter

#use nmtui to set fixed IP addresses (not DHCP) example: 192.168.0.23/24
sudo nmtui

sudo reboot   (important)
```
# configure
- sudo rfkill unblock bluetooth
- bluetoothctl
  - power on
  - agent on
  - scan on  (put your headset into pairing mode and find its MAC address)
  - pair 25:11:07:00:08:B4
  - trust 25:11:07:00:08:B4
  - connect 25:11:07:00:08:B4
  - scan off
  - ctrl-d

At this point "wpctl status" should show your headset as a device and a sink (good for listening to music)
```
pactl list short | grep bluez_card
79	bluez_card.25_11_07_00_08_B4	module-bluez5-device.c

pactl set-card-profile bluez_card.25_11_07_00_08_B4 headset-head-unit
# now it should be listed as Device, Sink and Source

```

# install talkkonnext
This takes a long time as it has to be compiled. In order to compile it you have to extend RAM space using swap and make a bigger swap space.
Note: all of these commands have to be run as root which is why the sudo su - is run first!!

```
sudo su -

fallocate -l 2G /var/tmp/tempswap
chmod 600 /var/tmp/tempswap
mkswap /var/tmp/tempswap
swapon /var/tmp/tempswap
free -h

mkdir /var/tmp/TMPDIR
export TMPDIR=/var/tmp/TMPDIR

wget https://raw.githubusercontent.com/talkkonnect/talkkonnect/main/scripts/tk-build-v1.sh
# this next step takes about an hour ...
bash tk-build-v1.sh

# not needed but you can free up the space
swapoff /var/tmp/tempswap
rm /var/tmp/tempswap

##chown -R talkkonnect:talkkonnect /home/talkkonnect
chown -R pro:pro /home/talkkonnect
usermod -aG audio,dialout,gpio talkkonnect 2>/dev/null || usermod -aG audio,dialout talkkonnect
usermod -aG audio,dialout,gpio pro 2>/dev/null || usermod -aG audio,dialout pro
touch /var/log/talkkonnect.log
chown pro:pro /var/log/talkkonnect.log
loginctl enable-linger pro
usermod -aG bluetooth talkkonnect
usermod -s /bin/bash talkkonnect
sudo -u pro mkdir -p /home/pro/.config/systemd/user

```

Setup talkkonnect as a service
```
#transfer in the service file 
sftp
sftp> cd .config/systemd/user
sftp> put talkkonnect.service
sftp> cd /home/talkkonnect/gocode/src/github.com/talkkonnect/talkkonnect
sftp> put talkkonnect.xml 



#on the pi change ownership
sudo chown pro:pro /home/pro/.config/systemd/user/talkkonnect.service
sed -i "s/talk2/$(uname -n-)/g" /home/talkkonnect/gocode/src/github.com/talkkonnect/talkkonnect/talkkonnect.xml

```

Make sure the talkkonnect files are owned by pro user:
- sudo chown -R pro:pro /home/talkkonnect
- reboot
- as pro user:
- systemctl --user enable talkkonnect
- systemctl --user start talkkonnect
- systemctl --user status talkkonnect

# Fix Bluetooth script
It was found that sometimes on power up and rarely while in operation bluetooth would stop working and the following script would make sure that the bluetooth controller was powered up and that the headset was connected. Note that this depends on the file /home/pro/.config/headset_mac be configured with the unique MAC address of the headset for each PI.
```
echo 25:11:07:00:08:B4 >/home/pro/.config/headset_mac
```

Use sftp to transfer the files: /usr/local/bin/fix-bt.sh and /etc/systemd/system/fix-bt.service
```
sudo chmod +x /usr/local/bin/fix-bt.sh
sudo systemctl daemon-reload
sudo systemctl enable --now fix-bt.timer

```

