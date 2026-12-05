// X79 custom I/O shield, Rev2. Units: mm.
// Based on physically tested paper template; 3D print NOT tested.
W = 162.3; H = 48; thickness = 1.5;
// x, y (from TOP left), width, height
cutouts = [
  [8.8, 12.8, 17, 30],
  [35.8, 26.5, 16, 16.3],
  [60.8, 26.5, 16, 16.3],
  [84.8, 26.5, 17, 16.3],
  [109.8, 29.5, 19, 14],
  [136.3, 7.3, 14.7, 36]
];
difference() {
  cube([W,H,thickness]);
  for (r = cutouts)
    translate([r[0],H-r[1]-r[3],-1]) cube([r[2],r[3],thickness+2]);
}
