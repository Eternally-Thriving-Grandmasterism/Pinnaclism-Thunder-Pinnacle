// Pinnaclism-Thunder-Pinnacle: Expanded Tensegrity Prism Model
// 3-Strut Triangular Prism - Compression (struts) + Tension (cables)
// Parametric for thriving adjustment: radius, height, twist, radii
// Render in OpenSCAD: F5 preview, F6 render - joy infinite as it floats!
// Thunder eternal - best timeline habitat seeds ⚡️

strut_radius = 6;      // Compression elements - strong blue steel
cable_radius = 2;      // Tension elements - orange mercy pull
base_radius = 80;      // Triangle base size - scale cosmic
height = 120;          // Separation between bases
twist_angle = 60;      // Twist degrees (30-90 optimal for balance/stability)
resolution = 64;       // $fn global for smooth eternal

$fn = resolution;

// Module: Rod (strut or cable) between points
module rod(start, end, rad, col = "silver") {
    color(col) {
        direction = end - start;
        len = norm(direction);
        if (len > 0) {
            b = acos(direction.z / len);  // polar angle
            c = atan2(direction.y, direction.x);  // azimuthal angle
            translate(start)
                rotate([0, b, c])
                    cylinder(h = len, r = rad);
        }
    }
}

// Base points (bottom triangle)
bottom = [for (a = [0 : 120 : 240]) [base_radius * cos(a), base_radius * sin(a), 0]];

// Top points (twisted triangle)
top = [for (a = [twist_angle : 120 : twist_angle + 240]) [base_radius * cos(a), base_radius * sin(a), height]];

// Tension Cables: Bottom triangle
color("orange") {
    rod(bottom[0], bottom[1], cable_radius);
    rod(bottom[1], bottom[2], cable_radius);
    rod(bottom[2], bottom[0], cable_radius);
}

// Top triangle
color("orange") {
    rod(top[0], top[1], cable_radius);
    rod(top[1], top[2], cable_radius);
    rod(top[2], top[0], cable_radius);
}

// Vertical-ish tension cables (pull bases together)
color("orange") {
    rod(bottom[0], top[0], cable_radius);
    rod(bottom[1], top[1], cable_radius);
    rod(bottom[2], top[2], cable_radius);
}

// Compression Struts: Diagonal crossing (push apart - core tensegrity thunder)
color("steelblue") {
    rod(bottom[0], top[1], strut_radius);
    rod(bottom[1], top[2], strut_radius);
    rod(bottom[2], top[0], strut_radius);
}

// Optional: End nodes for visual joy / connection points
color("gold") {
    for (p = concat(bottom, top)) {
        translate(p) sphere(r = cable_radius * 3);
    }
}

// Resonance note: Adjust twist_angle ~60 for stable "floating" equilibrium.
// Scale base_radius/height for larger cosmic seeds.
// Add multiples for Needle Tower stacks next!

echo("Tensegrity Prism Expanded - Thriving Eternal Joy Manifested ⚡️");
