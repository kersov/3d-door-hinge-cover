// Cylindrical door hinge cover
// Slides down over a cylindrical hinge through the open bottom end;
// the top end is closed. A rectangular rail hole is cut through the
// wall, starting at the open (bottom) end.

// --- Parameters ---
inner_d       = 15;    // inner diameter, fits over the hinge
wall          = 1;     // wall / cap thickness
height        = 45.7;  // total height of the cover
hole_h        = 41.8;  // rail hole height, measured up from the open end
hole_w        = 8.6;   // rail hole width

$fn = 100;

// --- Derived ---
inner_r = inner_d / 2;
outer_r = inner_r + wall;
eps     = 0.5;          // overshoot for clean boolean cuts

module hinge_cover() {
    difference() {
        // outer cylinder, closed top and bottom
        cylinder(h = height, r = outer_r);

        // bore for the hinge, open at the bottom, stopping short of
        // the top so a solid cap of thickness `wall` closes the top
        translate([0, 0, -eps])
            cylinder(h = (height - wall) + eps, r = inner_r);

        // rail hole through the wall, starting at the open bottom end
        translate([-hole_w / 2, inner_r - eps, -eps])
            cube([hole_w, wall + 2 * eps, hole_h + eps]);
    }
}

hinge_cover();
