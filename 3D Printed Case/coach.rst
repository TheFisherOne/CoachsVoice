.. code:: ipython3

    # the very first load takes several tens of seconds to load (JIT compiler is involved)
    # import jupyterbuild3d as JB3
    import test3d as JB3
    import pymesh
    view=None;
    small=0.01

.. code:: ipython3

    #the ethernet switch cutout
    sw_wid=71.0
    sw_len=105.3
    sw_hei=25.4
    switch=JB3.openSCAD_cube([sw_len, sw_wid, sw_hei])
    # view=switch.show(view, showAxis=True)

.. code:: ipython3

    # the hub with 3 USB and 1 ethernet
    hub_wid=16.0
    hub_hei=25.5
    hub_len=98.0
    hub=JB3.openSCAD_cube([hub_len, hub_wid, hub_hei])
    #view=hub.show(view, showAxis=True)

.. code:: ipython3

    #the pi board
    pi_wid=30.6;
    pi_len=65.0;
    pi_hei=1.5;
    pi_holes=6.2;
    pi_board=JB3.openSCAD_cube([pi_len, pi_wid, pi_hei])
    
    pi_end_connector_thi=3.0; # includes pcb
    pi_end_connector= JB3.openSCAD_cube([pi_holes+small, pi_wid - 2*pi_holes, pi_end_connector_thi+small]).translate([-small, pi_holes,-small]);
    
    pi_gpio_hei=2.5
    pi_gpio_wid=6.0
    pi_gpio_offset=1.5
    pi_gpio=JB3.openSCAD_cube([pi_len-pi_holes+small, pi_gpio_wid, pi_gpio_hei + small]).translate([pi_holes, pi_gpio_offset, -pi_gpio_hei+small]);
    
    pi_side_connector_hei=5.2
    pi_side_connector_wid=9.6;
    pi_side_connector=JB3.openSCAD_cube([pi_len-pi_holes+small, pi_side_connector_wid+small, pi_side_connector_hei + small]).translate([pi_holes, pi_wid-pi_side_connector_wid, -small]);
    
    pi_usb_cable_wid=2.0;
    pi_usb_cable_hei=4.2;
    pi_usb_cable_small=JB3.openSCAD_cube([pi_len-pi_holes+small, pi_usb_cable_wid+small, pi_side_connector_hei-pi_hei + small]).translate([pi_holes, pi_wid, pi_hei]);
    
    pi = pi_board.union([pi_end_connector, pi_gpio,pi_side_connector,pi_usb_cable_small])
    # view=pi.show(view, showAxis=True)

.. code:: ipython3

    wall=5.0;
    eth_space = 30.0;
    side_hei=120.0;
    slide_dep=1.0;
    hub_angle=27.0;
    side_wall = JB3.openSCAD_cube([wall, sw_wid+eth_space, side_hei+wall]).translate([-wall,0,-wall])
    side_wall2= side_wall.translate([sw_len+wall,0,0])
    foot=JB3.openSCAD_cube([3*wall, sw_wid+eth_space, wall]).translate([-wall,0,-wall])
    foot2=foot.translate([sw_len-wall,0,0])
    across_bar=JB3.openSCAD_cube([sw_len+2*small, wall, wall])
    power_cutout=JB3.openSCAD_cube([wall,40,2*wall]).translate([wall,sw_wid/2,side_hei-2*wall+small])
    across_wall=JB3.openSCAD_cube([sw_len+2*small, wall, side_hei-sw_hei]).rotateX(-12).translate([0, sw_wid-wall, sw_hei]).difference([power_cutout])
    
    bar1=across_bar.translate([-small, sw_wid-wall,sw_hei])
    bar2=bar1.translate([0,-pi_wid-wall+slide_dep*2,0])
    bar3=bar1.translate([0,-sw_wid+wall,0])
    sloped_wall=JB3.openSCAD_cube([sw_len+2*small, wall,44]).rotateX(-hub_angle).translate([-small,sw_wid-wall-pi_wid-wall+slide_dep*2,sw_hei])
    
    # angled_cut=JB3.openSCAD_cube([sw_len+2*wall+2*small,sw_len+2*wall+2*small,30]).rotateX(-hub_angle).translate([-wall-small,-10,side_hei-32]);
    foot_stop1=JB3.openSCAD_cube([3*wall,eth_space, wall]).translate([-small, sw_wid,-small])
    foot_stop2=foot_stop1.translate([sw_len-3*wall,0,0])
    
    power_plug=JB3.openSCAD_cylinder(d=12, h=wall+2*small,FN=32).rotateY(90).translate([small,(eth_space+sw_wid)*.4,side_hei-14])
    
    box1=side_wall.union([foot,side_wall2, foot2, bar1,bar2,bar3,across_wall,sloped_wall,foot_stop1,foot_stop2]).difference([power_plug])
    view=box1.show(view, showAxis=True)

.. code:: ipython3

    cpu_base=JB3.openSCAD_cube([wall*2.0, pi_wid+2*wall-3*slide_dep, pi_len+0.5*wall]);
    cpu_air=JB3.openSCAD_cube([wall*3, pi_wid-2*slide_dep, pi_len+2*wall]).translate([-small, wall+slide_dep, wall+3]);
    pi1=pi.rotateY(90).translate([wall*1.5/2+pi_hei/2,wall-0*slide_dep, wall/2])
    connector_space=JB3.openSCAD_cube([wall,wall,pi_len]).translate([-small, pi_wid+wall+1+slide_dep,wall])
    cpu_holder_wid=pi_wid+2*wall-3*slide_dep
    temp=cpu_base.difference([cpu_air, pi1,connector_space])
    
    view=temp.show(view, showAxis=True)
    
    cpu_holder=temp.rotateZ(180).translate([wall*2,cpu_holder_wid,0])

.. code:: ipython3

    cpu_slot1=JB3.openSCAD_cube([8.5, pi_wid+4,200]).translate([0,-2,5]);
    cpu_slot2=JB3.openSCAD_cube([14.5, 8,200]).translate([0,pi_wid+4-8-2,5]);
    cpu_slot1=cpu_slot1.union([cpu_slot2]).rotateX(90-hub_angle).translate([6.5,14, 64])
    
    hub1=hub.rotateY(90).rotateZ(90).rotateX(45).translate([18, wall,sw_hei+19]);
    
    cpu_holder1=cpu_holder.rotateX(90-hub_angle).translate([3,15, 65])
    
    sep=34.0
    cpu_slot2=    cpu_slot1.translate([sep,0,0])
    hub2=              hub1.translate([sep,0,0])
    cpu_holder2=cpu_holder1.translate([sep,0,0])
    
    cpu_slot3=    cpu_slot1.translate([2*sep,0,0])
    hub3=              hub1.translate([2*sep,0,0])
    cpu_holder3=cpu_holder1.translate([2*sep,0,0])
    
    box1a=box1.difference([cpu_slot1,hub1,cpu_slot2, hub2,cpu_slot3,hub3])
    
    box2=box1a.union([cpu_holder1,cpu_holder2,cpu_holder3])
    
    view=box2.show(view,showAxis=True)

.. code:: ipython3

     box2.export('coach3.obj')

.. code:: ipython3

    # side_wall = JB3.openSCAD_cube([wall, sw_wid+eth_space, side_hei+wall]).translate([-wall,0,-wall])
    # side_wall2= sideJB3.openSCAD_cube([wall,_wall.translate([sw_len+wall,0,0])
    gap=0.9
    front_wall=JB3.openSCAD_cube([sw_len+2*wall,wall,side_hei+2*wall]).translate([-wall,-wall,-wall])
    front_lip=JB3.openSCAD_cube([sw_len-4*wall, wall,wall]).translate([2*wall,-small, -wall])
    block=JB3.openSCAD_cube([sw_len, wall,wall]).translate([0,-small, side_hei-wall])
    wall1=front_wall.union([front_lip,block]).translate([0,0,-(side_hei+1*wall)]).rotateX(-3)
    
    wall2=wall1.mirrorZ().translate([sw_len,sw_len-wall+gap+2*small,0])
    
    rear_wall=front_wall.translate([0,sw_len+gap,0])
    rear_lip=front_lip.translate([0,sw_len+gap-2*wall+small,0])
    top=JB3.openSCAD_cube([sw_len+2*wall, sw_len-wall+gap+2*small, wall]).translate([-wall, -small,-wall ])
    
    block2=block.translate([0,sw_len+gap-2*wall+2*small,0])
    temp=wall1.union([ top,wall2])
    view=temp.show(view, showAxis=True)                              

.. code:: ipython3

    x_offset=11
    y_offset=18
    air_hole=pymesh.load_mesh('crossed-tennis-rackets-v2.stl').scale([.15,.15,2])
    air_hole1=air_hole.translate([x_offset,y_offset,-wall-small])
    air_hole2=air_hole1.translate([0,sw_len-y_offset*2,0])
    air_hole3=air_hole1.translate([sw_wid+eth_space-2*x_offset,0,0])
    air_hole4=air_hole3.translate([0,sw_len-y_offset*2,0])
    
    side_hole1 = air_hole.rotateX(-90).translate([x_offset, 5, -side_hei+sw_hei+y_offset])
    side_hole2=side_hole1.translate([(sw_len-2*x_offset)/2,0,0])
    side_hole3=side_hole1.translate([sw_len-2*x_offset,0,0])
    
    side_hole1a=side_hole1.translate([0,sw_len-7,0])
    side_hole2a=side_hole2.translate([0,sw_len-7,0])
    side_hole3a=side_hole3.translate([0,sw_len-7,0])
    
    side_hole1b=side_hole1a.translate([0,3,60])
    side_hole2b=side_hole2a.translate([0,3,60])
    side_hole3b=side_hole3a.translate([0,3,60])
    
    side_hole1c=side_hole1.translate([0,-3,60])
    side_hole2c=side_hole2.translate([0,-3,60])
    side_hole3c=side_hole3.translate([0,-3,60])
    
    cover=temp.difference([air_hole1,air_hole2,air_hole3,air_hole4,side_hole1,side_hole2,side_hole3,
                           side_hole1a,side_hole2a, side_hole3a,side_hole1b, side_hole2b, side_hole3b,
                           side_hole1c, side_hole2c, side_hole3c])
    view=cover.show(view) 

.. code:: ipython3

    temp.export('cover.obj')

