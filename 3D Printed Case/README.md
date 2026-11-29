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
The Cover is reatively simple, it is designed to be a simple C clam shell with 3 sides that fits over the main fram and locks in place. THe 
