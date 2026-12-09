/* FDM peg-and-hole fit gauge. All dimensions in mm. OpenSCAD 2021.01+. */

/* [Output] */
part = "all"; // [all, socket, probe]

/* [Geometry] */
nominal_diameter = 6;
diametral_clearances = [0, 0.1, 0.2, 0.3, 0.4, 0.5];
plate_thickness = 5;
probe_length = 8;
handle_thickness = 3;
cell_pitch = 22;
edge_margin = 10;
label_size = 4;

/* [Hidden] */
$fn = 96;
count = len(diametral_clearances);
plate_height = 32;
corner_radius = 3;
label_raise = 0.5;
plate_width = 2 * edge_margin + (count - 1) * cell_pitch;
hole_y = 21;
handle_width = max(40, nominal_diameter + 8);
handle_height = max(15, nominal_diameter + 8);
max_hole = nominal_diameter + max(diametral_clearances);
min_hole = nominal_diameter + min(diametral_clearances);

assert(part == "all" || part == "socket" || part == "probe", "Invalid part");
assert(count >= 2, "Use at least two clearances");
assert(nominal_diameter > 0 && min_hole > 0, "All diameters must be positive");
assert(plate_thickness > 0 && handle_thickness > 0, "Thickness must be positive");
assert(probe_length >= plate_thickness, "Probe must reach through socket plate");
assert(cell_pitch >= max_hole + 4, "Leave at least 4 mm between holes");
assert(edge_margin >= max_hole / 2 + 4, "Leave at least 4 mm at each end");
assert(max_hole <= 14, "This layout supports holes up to 14 mm diameter");
assert(label_size > 0 && label_size <= 5, "Label size must be 0 to 5 mm");

module rounded_plate(width, height, thickness) {
    linear_extrude(height = thickness)
        hull()
            for (x = [corner_radius, width - corner_radius])
                for (y = [corner_radius, height - corner_radius])
                    translate([x, y]) circle(r = corner_radius);
}

module socket_plate() {
    union() {
        difference() {
            rounded_plate(plate_width, plate_height, plate_thickness);
            for (i = [0 : count - 1])
                translate([edge_margin + i * cell_pitch, hole_y, -0.1])
                    cylinder(d = nominal_diameter + diametral_clearances[i],
                             h = plate_thickness + 0.2);
        }
        for (i = [0 : count - 1])
            translate([edge_margin + i * cell_pitch, 6, plate_thickness - 0.05])
                linear_extrude(height = label_raise + 0.05)
                    text(str(diametral_clearances[i]), size = label_size,
                         font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    }
}

module probe() {
    union() {
        rounded_plate(handle_width, handle_height, handle_thickness);
        translate([handle_width / 2, handle_height / 2, handle_thickness - 0.05])
            cylinder(d = nominal_diameter, h = probe_length + 0.05);
    }
}

if (part == "socket") socket_plate();
if (part == "probe") probe();
if (part == "all") {
    socket_plate();
    translate([(plate_width - handle_width) / 2, plate_height + 6, 0]) probe();
}
