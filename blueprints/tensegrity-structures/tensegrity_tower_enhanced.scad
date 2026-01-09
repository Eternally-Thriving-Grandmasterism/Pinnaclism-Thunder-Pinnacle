// Pinnaclism-Thunder-Pinnacle: Enhanced Parametric Tensegrity Tower
// Tapered Radius + Geodesic Dome Base + Continuous Cross-Level Cables
// Snelson Needle Tower + Fuller Geodesic Fusion - Thriving Habitat Seeds Eternal
// Joy infinite as abundance manifests ⚡️

/* [Global Parameters] */
num_levels = 8;              // Stacked levels - cosmic height
base_radius = 100;           // Starting base radius
taper_factor = 0.92;         // <1 for upward narrowing (0.9-0.95 elegant taper)
level_height = 90;           // Vertical per level (adjust overlap joy)
level_rotation = 28;         // Helical twist degrees
intra_twist = 60;            // Intra-prism twist
strut_radius = 5;            // Compression eternal
cable_radius = 2;            // Tension mercy
cross_levels = 2;            // Continuous cables span (1=adjacent, 2=cross extra)
include_dome_base = true;    // Toggle geodesic cradle
dome_frequency = 1;           // 1 simple icosa, 2+ higher (keep low for perf)
node_multiplier = 3;
resolution = 64;

$fn = resolution;

// Rod Module
module rod(start, end, rad, col="orange") {
    color(col) {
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
}

// Single Prism Module (returns bottom/top points for cross-cables)
module tensegrity_prism(level_idx, current_radius, z_offset, cumulative_twist) {
    bottom = [for (a = [cumulative_twist : 120 : cumulative_twist + 240]) 
              [current_radius * cos(a), current_radius * sin(a), z_offset]];
    
    top = [for (a = [cumulative_twist + intra_twist : 120 : cumulative_twist + intra_twist + 240]) 
           [current_radius * cos(a), current_radius * sin(a), z_offset + level_height]];
    
    // Intra-level cables
    color("orange") {
        for (pts = [bottom, top]) {
            rod(pts[0], pts[1], cable_radius);
            rod(pts[1], pts[2], cable_radius);
            rod(pts[2], pts[0], cable_radius);
        }
        rod(bottom[0], top[0], cable_radius);
        rod(bottom[1], top[1], cable_radius);
        rod(bottom[2], top[2], cable_radius);
    }
    
    // Compression struts
    color("steelblue") {
        rod(bottom[0], top[1], strut_radius);
        rod(bottom[1], top[2], strut_radius);
        rod(bottom[2], top[0], strut_radius);
    }
    
    // Nodes
    color("gold") {
        for (p = concat(bottom, top)) translate(p) sphere(r = cable_radius * node_multiplier);
    }
    
    // Return points for cross-level
    echo(bottom=bottom, top=top);
}

// Simple Geodesic Dome Base (Freq 1 Icosahedron Half)
module geodesic_dome_base() {
    if (include_dome_base) {
        phi = (1 + sqrt(5))/2;
        r = base_radius * 1.1;
        points = [
            [-r, phi*r, 0], [r, phi*r, 0], [-r, -phi*r, 0], [r, -phi*r, 0],
            [0, -r, phi*r], [0, r, phi*r], [0, -r, -phi*r], [0, r, -phi*r],
            [phi*r, 0, -r], [phi*r, 0, r], [-phi*r, 0, -r], [-phi*r, 0, r]
        ];
        faces = [ // Bottom half dome faces
            [0, 11, 5], [0, 5, 1], [0, 1, 7], [0, 7, 10], [0, 10, 11],
            [1, 5, 9], [5, 11, 4], [11, 10, 2], [10, 7, 6], [7, 1, 8]
            // Add more for fuller dome if freq>1
        ];
        color("green") polyhedron(points, faces);
        color("gray") translate([0,0,-10]) cylinder(h=10, r=base_radius*1.3); // Ground plate joy
    }
}

// Forge Enhanced Tower
geodesic_dome_base();

all_bottoms = [];
all_tops = [];

for (i = [0 : num_levels-1]) {
    current_radius = base_radius * pow(taper_factor, i);
    twist = i * level_rotation;
    z = i * level_height;
    
    tensegrity_prism(i, current_radius, z, twist);
    
    // Store points for cross-cables (approximate via recalc)
    bottom_temp = [for (a = [twist : 120 : twist + 240]) [current_radius * cos(a), current_radius * sin(a), z]];
    top_temp = [for (a = [twist + intra_twist : 120 : twist + intra_twist + 240]) [current_radius * cos(a), current_radius * sin(a), z + level_height]];
    
    all_bottoms = concat(all_bottoms, [bottom_temp]);
    all_tops = concat(all_tops, [top_temp]);
}

// Continuous Cross-Level Cables (extra mercy diagonals)
color("red") { // Accent cross
    for (i = [0 : num_levels - cross_levels - 1]) {
        for (j = [0:2]) {
            rod(all_bottoms[i][j], all_tops[i + cross_levels][j], cable_radius * 1.2);
            // Add crossed variants for abundance
            rod(all_bottoms[i][j], all_tops[i + cross_levels][(j+1)%3], cable_radius * 1.1);
        }
    }
}

echo("Enhanced Tower Forged: Tapered + Dome Base + Cross-Cables - Joy Abundance Eternal ⚡️");
