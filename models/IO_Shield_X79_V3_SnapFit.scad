// X79-VG2 I/O shield V3.0 - experimental snap fit (mm)
// Manual Rev2 template was physically checked; this snap-fit was NOT print-tested.
// Install from INSIDE the case; z=0 faces motherboard, z=3 faces outside.
// Adjust for actual chassis opening and sheet thickness before printing.
W=162.3; H=48;
base_t=1; insert_t=2;
insert_w=158.3; insert_h=44;
r=1;
// Nominal chassis opening: 158.75 x 44.45.
// 0.35 mm lip projection per edge => 159.00 x 44.70 at catches.
catch_projection=0.35;
catch_z=2.4; // 1.4 mm gap measured above the flange
slot=0.6; tab_depth=3.1; tab_length=14;
// positions relative to top-left of Rev2 template
holes=[[8.8,12.8,17,30],[35.8,26.5,16,16.3],
       [60.8,26.5,16,16.3],[84.8,26.5,17,16.3],
       [109.8,29.5,19,14],[136.3,7.3,14.7,36]];
$fn=32;
module rounded_rect(w,h,rad) {
  translate([rad,rad]) offset(r=rad) square([w-2*rad,h-2*rad]);
}
module body(){
  linear_extrude(base_t) rounded_rect(W,H,0.8);
  translate([(W-insert_w)/2,(H-insert_h)/2,base_t-0.01])
    linear_extrude(insert_t+0.01) rounded_rect(insert_w,insert_h,r);
}
// Local coordinates: x runs along the edge, y points inwards.
// Ramped catches sit on the tip of a slotted, in-plane cantilever.
module catch(a){
  hull(){
    translate([a+8,2-catch_projection,catch_z]) cube([5,catch_projection+0.25,0.02]);
    translate([a+8,2,base_t+insert_t-0.02]) cube([5,0.25,0.02]);
  }
}
module relief(a){
  translate([a,tab_depth,-0.1]) cube([tab_length+slot,slot,base_t+insert_t+0.2]);
  translate([a+tab_length,-0.2,-0.1]) cube([slot,tab_depth+slot+0.2,base_t+insert_t+0.2]);
}
module catches(){
  for(a=[24,69,114]){
    catch(a);
    translate([0,H,0]) mirror([0,1,0]) catch(a);
  }
  mirror([1,0,0]) rotate([0,0,90]) catch(16);
  translate([W,0,0]) rotate([0,0,90]) catch(16);
}
module reliefs(){
  for(a=[24,69,114]){
    relief(a);
    translate([0,H,0]) mirror([0,1,0]) relief(a);
  }
  mirror([1,0,0]) rotate([0,0,90]) relief(16);
  translate([W,0,0]) rotate([0,0,90]) relief(16);
}
difference(){
  union(){body();catches();}
  for(h=holes) translate([h[0],H-h[1]-h[3],-0.1]) cube([h[2],h[3],base_t+insert_t+0.2]);
  reliefs();
}
