# CoachsVoice
A tool for a coach to talk to several players at the same time using bluetooth headsets. In particular designed for a tennis pro so that they do not have to yell across the net.

## Bluetooth Headsets
This is designed to be used with Bluetooth headsets that use Bone Conduction. The BLuetooth connection means that the athelete does not have to carry any device other than the headset. The Bluetooth range is sufficient for a lot of sports as there are never any walls in the way to reduce range. Both the coach and the student only have the headset to wear, there is nothing to be clipped to the belt, and no wires.
- Bone Conduction is good because:
  -  they are light weight, do not move during sporting activities
  -  they do not block the ear, so you can hear (important when playing sports)
  -  they are comfortable and easy to wear for many hours
  -  they are easy to wipe clean or disinfect so they can be shared without the "ick" of ear wax.
This is designed to allow 2-way communication between the coach and players, but was initially implemented with communication only going 1-way from coach to players. Initially supporting only 2 players, but the design allows this to be extended.
### One Bluetooth Headset per CPU/OS
I did a number of experiments and was unable to make 2 headsets work reliably on one Phone or on one Raspberry Pi Zero 2W.
### Ethernet vs Wifi
I had a lot of trouble running WiFi and Bluetooth on the same device. This is even when I used the onboard Wifi radio on the Raspberry Pi, and a USB plug in radio for the Bluetooth.
### Bluetooth 5.2
Older versions of Bluetooth did not work well in headset mode. It seems that most of the Bluetooth headsets are being used to listen to music. I did find out that there is more than one version of Raspberry Pi Zero 2W, one of them has a newer bluetooth radio, but I found both to be unstable. So I used a USB dongle with Bluetooth 5.2
- Older Pi: Broadcom BCM43436S Bluetooth 4.1
- Newer Pi: Broadcom BCM43436P Bluetooth 4.2

 ### Ethernet Switch
 Since I could not use Wifi I purchased a cheap Ethernet switch from Amazon. Note that to connect only 2 PIs you do not need a switch, but I wanted to connect 3.
 - https://www.amazon.ca/dp/B07SH2RGYB MERCUSYS MS105G, 5 Port Gigabit Ethernet Desktop Switch
 - It came with wall adapter rated at 5VDC output, but actually put out about 4.7 VDC
 - I attempted to use a different wall adapter ALSO rated at 5VDC and it SMOKED the ethernet switch. This other adapter produced 5.7VDC. Hard to believe that the Ethernet switch couldn't handle 1V overvoltage, but then it is a cheap switch. I eventually added a ultra low drop out 5V voltage regulator that I purchased from DigiKey for CAD$0.80. But of course with shipping it ended up costing more than the ethernet switch.
   - PART: MCP1700-5002E/TO-ND
   - MFG : MICROCHIP TECHNOLOGY / MCP1700-5002E/TO
   - DESC: IC REG LINEAR 5V 250MA TO92-3 
   - ECCN: EAR99 HTSUS: 8542.39.0090
   - ROHS3 COMP REACH UNAFFECTED 23-JAN-2024

## Hardware 
### Per headset stuff (Quantity 3)
- Raspberry PI Zero 2w https://www.amazon.ca/dp/B09LH5SBPS 
- Short Ethernet cable https://www.amazon.ca/dp/B0BZR8GXFW CableCreation CAT6 Ethernet Cable 360° Rotation 0.82 Feet/0.25M
- Micro USB Hub with Ethernet https://www.amazon.ca/dp/B0FF9NDWKH Micro USB OTG Hub with Ethernet, 3-Port USB 2.0 Adapter | 10/100M Ethernet, 3x USB 2.0
- Bluetooth 5.3 Dongle https://www.amazon.ca/dp/B09DMP6T22 TP-Link USB Bluetooth Adapter for PC, Bluetooth 5.3 Dongle Receiver (UB500)
  - Alternate (cheaper) Headset https://www.amazon.ca/dp/B0BKSZHJVR
- Shokz Headset https://www.amazon.ca/dp/B09BVZ22H8 SHOKZ OpenMove Open Ear Bone Conduction Headphones, Grey, Sweat Resistant
- Cheaper Headset https://www.amazon.ca/dp/B0BKSZHJVR MONODEAL Bone Conduction Headphones with Mic, BT 5.3 Open Ear Headphones with Noise-Canceling Boom Microphone,

### Power Supply Stuff
- https://www.amazon.ca/dp/B0GYM8B3P1 AC100-240V to DC 5V 10A 50W Power Supply Adapter Converter Transformer with 5.5 x 2.5mm Plug
- https://www.amazon.ca/dp/B0C8CXB6Q3 Micro USB Male 2 Pin Bare Wire,1M/3.3FT Micro USB to Open End Pigtail Power Cable Easy Soldering,Micro USB 5V/3A for Micro USB Equipment
- https://www.amazon.ca/dp/B07VTZX2RK 5.5MM x 2.5MM Solder Power Jack Adapter Connector
