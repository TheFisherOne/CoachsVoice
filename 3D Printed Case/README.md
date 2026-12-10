# 3D Printed Case
To house the 3 Raspberry Pi Zero 2W and additional components I created a two piece 3D print. It utilized 2 STL files that I got AI to generate for me:
- crossed-tennis-rackets-v2.stl - I used this to create air holes in the case with an interesting pattern.
- coaches-voice-logo.stl - this was used to create a 2 color print by merging this with the cover.obj
The 2 .obj files can be uploaded into most slicers, supports are needed.
 
## Tools
I used a docker container that I made a long time ago for my 3d design work. It is similar to openSCAD but actually runs inside a jupyter notebook.


- docker run -p 8888:8888 thefisherone/jupyterbuild3d:1.0.4
- http://localhost:8888/
- 3dcode

II included the notebook file plus a text version of just the python code. 

## Cover
The Cover is reatively simple, it is designed to be a simple C clam shell with 3 sides that fits over the main frame and locks in place. The sides were rotated 3 degrees inward so that they hold tight with a spring effect when you place it on. 
Supports are needed for the print although they are minimized by printing it with the top side down (rotate 180 degrees) and the 2 walls vertical. The only supports are to support the 2 lips that help lock the cover in place.
The logo also has to be rotated 180 degrees and centered. The height of the logo is not that important, you can make it smaller by scalling in the Z direction. If you don't have a 2 color 3D printer you can just skip the logo or do a difference.
I printed in PLA with a 0.4 mm nozzle and a 0.2mm layer height, using standard supports. This is fairly generic. Obviously the colors do not matter.
See the file cover.obj, this format is compatible with most slicers.

The logo is optional, if desired it can be shrunk in the Z direction, it too needs to be rotated 180 degrees and then centered in both directions on the cover.

## Coach (main box)
The main box is quite complicated. At the bottom is a holder for an Ethernet switch and above it are holders to hold the 3 Raspberry PIs and 3 USB/Ethernet hubs. I avoided using any screws. There is also a cutout to hold a 5.5mm plug for the 5V power.

See the file coach3.obj
