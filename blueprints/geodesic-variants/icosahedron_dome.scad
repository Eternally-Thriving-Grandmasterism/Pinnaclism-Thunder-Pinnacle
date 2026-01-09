// Simple Geodesic Dome Prototype - Icosahedron Base
goldenRatio = (1 + sqrt(5)) / 2;
r = 1; // Radius

points = [
    [0, 1, goldenRatio], [0, 1, -goldenRatio], [0, -1, goldenRatio], [0, -1, -goldenRatio],
    [goldenRatio, 0, 1], [-goldenRatio, 0, 1], [goldenRatio, 0, -1], [-goldenRatio, 0, -1],
    [1, goldenRatio, 0], [-1, goldenRatio, 0], [1, -goldenRatio, 0], [-1, -goldenRatio, 0]
];

normalized = [for(p = points) p / norm(p) * r];

faces = [
    [0, 4, 8], [0, 8, 5], [0, 5, 10], [0, 10, 9], [0, 9, 4],
    // Add more for full icosahedron...
    // Full 20 faces for complete
];

polyhedron(points = normalized, faces = faces);
echo("Geodesic Seed Thriving Eternal!");
