obyt_d=19.05;
obyt_h=38.1;
obyf_d=19.05;
obyf_h=88.9;
tbyf_d=38.1;
tbyf_h=88.9;
shelf_depth=406.4;
shelf_width=800.0;
case_height=1219.2;

module flat_shelf() {
    cube([tbyf_d, shelf_depth, tbyf_h]);

    translate([shelf_width-tbyf_d,0,0]) cube([tbyf_d, shelf_depth, tbyf_h]);

    translate([0,0,tbyf_h]) cube([shelf_width, tbyf_d, tbyf_h]);
    translate([0,shelf_depth-tbyf_d,tbyf_h])  cube([shelf_width, tbyf_d, tbyf_h]);
}

module shelf() {
    cube([tbyf_d, shelf_depth, tbyf_h]);

    translate([shelf_width-tbyf_d,0,0]) cube([tbyf_d, shelf_depth, tbyf_h]);

    translate([0,0,tbyf_h]) cube([shelf_width, tbyf_d, tbyf_h]);
    translate([0,shelf_depth-tbyf_h,tbyf_h+tbyf_d]) rotate([-90,0,0]) cube([shelf_width, tbyf_d, tbyf_h]);
}

shelf();
translate([0,0,case_height/2-tbyf_h]) shelf();
translate([0,0,case_height-2*tbyf_h]) flat_shelf();

module legs() {
    translate([-obyf_d,0,0]) cube([obyf_d, obyf_h, case_height]);
    translate([-obyf_d,shelf_depth-obyf_h,0]) cube([obyf_d, obyf_h, case_height]);
}

legs();
translate([shelf_width+obyf_d,0,0])
    legs();

/*
module bucket() {
    translate([50,420,245]) rotate([140,0,0]) import("lib/bucket.STL");
}


bucket();
bucket_offset=375;
translate([0,0,case_height/2-tbyf_h]) bucket();
translate([bucket_offset,0,case_height/2-tbyf_h]) bucket();
translate([bucket_offset,0,0]) bucket();
*/

// Shelf

module top_shelf() {
    translate([0,tbyf_d,case_height-tbyf_h]) cube([shelf_width, shelf_depth-2*tbyf_d, obyf_d]);

    // left and right rail
    translate([0,tbyf_d,case_height-obyt_h]) cube([obyt_d,shelf_depth-2*tbyf_d,obyt_h]);
    translate([shelf_width-obyf_d,tbyf_d,case_height-obyt_h]) cube([obyt_d,shelf_depth-2*tbyf_d,obyt_h]);
}

top_shelf();
