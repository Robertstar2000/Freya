/* FREYA December 10 master concept, not production CAD.
   12 vertical 4 cc nominal vials around a centerline auger.
   Dimensions except 298 mm overall and 4 cc capacity are illustrative.
   No lab-on-chip, isotope detector, optical reader or gas transfer lines. */
$fn=48;
probe_length=298;
vial_count=12;
vial_volume_cc=4;
vial_inner_d=8.5;
vial_inner_h=vial_volume_cc*1000/(PI*pow(vial_inner_d/2,2));
vial_wall=.7;
vial_outer_d=vial_inner_d+2*vial_wall;
radius=25;
z_vial=108;
index=0; // [0:11]
top_lift=12; // [0:20]
module vial(){
 color([.92,.48,.07,.7]) difference(){
  cylinder(d=vial_outer_d,h=vial_inner_h+2);
  translate([0,0,1]) cylinder(d=vial_inner_d,h=vial_inner_h+2);
 }
 color("skyblue") translate([0,0,-4]) cylinder(d=vial_outer_d,h=3); // sonic
}
module carousel(){
 color("slategray") translate([0,0,z_vial-8]) difference(){
 cylinder(d=radius*2+vial_outer_d+3,h=4);translate([0,0,-1])cylinder(d=12,h=6);}
 rotate([0,0,index*360/vial_count])
 for(i=[0:vial_count-1])rotate([0,0,i*360/vial_count])translate([radius,0,z_vial])vial();
 color("silver") translate([0,0,z_vial+vial_inner_h+3+top_lift]) difference(){cylinder(d=radius*2+vial_outer_d+3,h=5);translate([0,0,-1])cylinder(d=12,h=7);}
 for(i=[0:vial_count-1])rotate([0,0,i*360/vial_count])translate([radius,0,z_vial+vial_inner_h+8+top_lift])color("teal")cylinder(d=5,h=3); // MEMS
}
color("gray") cylinder(d1=10,d2=64,h=64);
color("silver") translate([0,0,64])cylinder(d=10,h=155);
for(i=[0:18])rotate([0,0,i*55])translate([0,0,65+i*8])color("darkgray")cube([15,2,2]); // schematic auger flights
color("gray")translate([0,0,88])cylinder(d=23,h=12); // bottom drive
carousel();
color("gold") translate([0,-2,z_vial+vial_inner_h+2])cube([radius,4,2]); // scraper
color("green")translate([-27,-6,233])cube([54,12,38]); // avionics
color([.55,.62,.67,.3])translate([0,0,64])difference(){cylinder(d=68,h=probe_length-64);translate([0,0,-1])cylinder(d=64,h=probe_length);translate([0,-40,-1])cube([40,80,probe_length]);}
