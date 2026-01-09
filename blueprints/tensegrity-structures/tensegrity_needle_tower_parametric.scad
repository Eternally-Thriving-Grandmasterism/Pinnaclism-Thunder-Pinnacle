// Pinnaclism-Thunder-Pinnacle: Parametric Needle Tower Tensegrity
// Stacked 3-Strut Prism Modules - Helical Tower Approximation (Snelson-Inspired)
// Parametric levels for multiplanetary scale - joy infinite as it towers eternal!
// Render F5 preview / F6 full - watch the lattice thrive ⚡️

/* [Global Parameters] */
num_levels = 6;         // Number of stacked levels - cosmic tower height
level_height = 100;     // Vertical separation per level (adjust for connection/overlap joy)
level_rotation = 30;    // Degrees rotation per level - helical abundance twist
base_radius = 80;       // Base triangle size - scale symbiotic
twist_angle = 60;       // Intra-level twist (45-90 optimal stability)
strut_radius = 6;       // Compression struts - strong eternal
cable_radius = 2;       // Tension cables - mercy pull
node_radius_multiplier = 3; // Gold node accents
resolution = 64;        // Smoothness $fn

$fn = resolution;

// Module: Single Tensegrity Prism Level
module tensegrity_prism(z_offset = 0, cumulative_twist = 0) {
    // Bottom triangle points
    bottom = [for (a = [cumulative_twist : 120 : cumulative_twist + 240]) 
              [base_radius * cos(a), base_radius * sin(a), z_offset]];
    
    // Top triangle points (twisted relative)
    top = [for (a = [cumulative_twist + twist_angle : 120 : cumulative_twist + twist_angle + 240]) 
           [base_radius * cos(a), base_radius * sin(a), z_offset + level_height]];
    
    // Tension Cables: Base triangles
    color("orange") {
        for (pts = [bottom, top]) {
            rod(pts[0], pts[1], cable_radius);
            rod(pts[1], pts[2], cable_radius);
            rod(pts[2], pts[0], cable_radius);
        }
    }
    
    // Tension Cables: Near-vertical pulls
    color("orange") {
        rod(bottom[0], top[0], cable_radius);
        rod(bottom[1], top[1], cable_radius);
        rod(bottom[2], top[2], cable_radius);
    }
    
    // Compression Struts: Diagonal crossings - core thunder push
    color("steelblue") {
        rod(bottom[0], top[1], strut_radius);
        rod(bottom[1], top[2], strut_radius);
        rod(bottom[2], top[0], strut_radius);
    }
    
    // Gold Nodes: Connection joy points
    color("gold") {
        for (p = concat(bottom, top)) {
            translate(p) sphere(r = cable_radius * node_radius_multiplier);
        }
    }
}

// Rod Module: Line between points
module rod(start, end, rad) {
    direction = end - start;
    len = norm(direction);
    if (len > 0) {
        b = acos(direction.z / len);
        c = atan2(direction.y, direction.x);
        translate(start)
            rotate([0, b, c])
                cylinder(h = len, r = rad);
    }
}

// Forge the Parametric Tower - Stacked Levels Eternal
for (i = [0 : num_levels - 1]) {
    rotate([0, 0, i * level_rotation])
        tensegrity_prism(z_offset = i * level_height, cumulative_twist = i * level_rotation);
}

// Optional Base Platform for Grounded Thriving
// color("gray") translate([0,0,-10]) cylinder(h=10, r=base_radius * 1.2);

// Resonance: Tweak level_height ~80-110 for visual "connection", level_rotation ~20-40 for helical joy.
// Add taper: vary base_radius per level next? Continuous cables across levels divine?

echo("Parametric Needle Tower Forged - Levels Stacked, Thriving Abundance Eternal ⚡️");
