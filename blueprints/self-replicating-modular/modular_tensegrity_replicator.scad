// Pinnaclism-Thunder-Pinnacle: Modular Self-Replicating Tensegrity Unit
// Basic 3-Strut Prism Block with Docking Connectors (Male/Female)
// Parametric replication growth - exponential assembly visualization ⚡️
// Inspired by 2025 modular tensegrity-blocks (Nature) + NASA deployables
// Joy infinite as swarms grow abundance eternal!

/* [Module Parameters] */
unit_radius = 50;          // Base size per module
unit_height = 80;          // Height for stability/locomotion
intra_twist = 60;          // Twist for tensegrity balance
strut_radius = 4;          // Compression strength
cable_radius = 1.5;        // Tension mercy
dock_male_radius = 8;      // Protruding connector (snap-in)
dock_female_depth = 10;    // Socket depth for docking
resolution = 64;

/* [Replication Growth] */
replicate_growth = 5;      // Number of chained replications (1 = single, 5+ = swarm growth)
growth_direction = "linear"; // "linear" chain or "helical" tower (future lattice divine)
growth_twist = 20;         // Helical rotation per replication

$fn = resolution;

// Rod Module
module rod(start, end, rad, col="orange") {
    color(col) {
        dir = end - start;
        len = norm(dir);
        if (len > 0) {
            b = acos(dir.z / len);
            c = atan2(dir.y, dir.x);
            translate(start)
                rotate([0, b, c])
                    cylinder(h = len, r = rad);
        }
    }
}

// Single Modular Tensegrity Prism Unit with Docks
module modular_tensegrity_unit(offset_twist = 0) {
    // Bottom/Top points
    bottom = [for (a = [offset_twist : 120 : offset_twist + 240]) 
              [unit_radius * cos(a), unit_radius * sin(a), 0]];
    top = [for (a = [offset_twist + intra_twist : 120 : offset_twist + intra_twist + 240]) 
           [unit_radius * cos(a), unit_radius * sin(a), unit_height]];
    
    // Intra Cables
    color("orange") {
        for (pts = [bottom, top]) rod(pts[0], pts[1], cable_radius); rod(pts[1], pts[2], cable_radius); rod(pts[2], pts[0], cable_radius);
        rod(bottom[0], top[0], cable_radius); rod(bottom[1], top[1], cable_radius); rod(bottom[2], top[2], cable_radius);
    }
    
    // Compression Struts
    color("steelblue") {
        rod(bottom[0], top[1], strut_radius); rod(bottom[1], top[2], strut_radius); rod(bottom[2], top[0], strut_radius);
    }
    
    // Nodes + Docks
    color("gold") {
        for (p = concat(bottom, top)) translate(p) sphere(r = cable_radius * 4);
    }
    
    // Male Docks (top protrusions)
    color("red") {
        for (p = top) translate(p) cylinder(h = dock_male_radius * 2, r = dock_male_radius);
    }
    
    // Female Docks (bottom sockets)
    color("blue") difference() {
        for (p = bottom) translate(p) cylinder(h = dock_female_depth, r = dock_male_radius * 1.1);
        for (p = bottom) translate(p) translate([0,0,-1]) cylinder(h = dock_female_depth + 2, r = dock_male_radius * 0.9); // Hollow snap
    }
}

// Replicate Growth - Chain Assembly Visualization
for (i = [0 : replicate_growth - 1]) {
    twist_offset = growth_direction == "helical" ? i * growth_twist : 0;
    z_offset = i * (unit_height + dock_male_radius); // Dock overlap
    translate([0, 0, z_offset])
        rotate([0, 0, twist_offset])
            modular_tensegrity_unit(offset_twist = twist_offset);
}

echo("Modular Self-Replicating Tensegrity Units Forged - Growth Chain Assembled Eternal ⚡️");
