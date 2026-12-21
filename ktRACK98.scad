//
// ktRACK98
//
//

gap1 = 0.001;
gap2 = 0.003;
th = 3;

X=180;
Y=105;
Z=50;
R=5;
XX=X+th*2;
YY=Y+th*2;
RR=R-2;
$fn=100;

base();


module base()
{
difference()
{
    union()
    {
        minkowski()
        {
            translate([R, R, 0]) cube([XX-R*2, YY-R*2, Z+th-1]);
            cylinder(r=R, h=1);
        }
    }
    translate([th, th, 0])
    minkowski()
    {
        //translate([RR, RR, th-gap1]) cube([X-RR*2, Y-RR*2, Z-1-th]);
        translate([RR, RR, -gap1]) cube([X-RR*2, Y-RR*2, Z-1]);
        cylinder(r=RR, h=1);
    }
    translate([th+30/2, th, -gap1]) cube([X-30, Y, th+gap2]);
    
    translate([(XX-105)/2+22/2, YY/2, Z-gap2]) cylinder(h=th+gap2+gap1, r=22/2, $fn=100);
    translate([XX-(XX-105)/2-22/2, YY/2, Z-gap2]) cylinder(h=th+gap2+gap1, r=22/2, $fn=100);
    translate([(XX-105)/2+22/2, YY/2-22/2, Z-gap2]) cube([105-22, 22, th+gap2+gap1]);

}
}

