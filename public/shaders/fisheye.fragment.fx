#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Scale and translate texture coordinate to range [-1.0, 1.0]
    vec2 coord = model_uv * 2.0 - 1.0;

    // Angle of the texture coordinate
    float theta = atan(coord.y, coord.x);

    // Radius = magnitude of texture coordinate, raised to the power of 1.5
    float radius = pow(length(coord), 1.5);

    // Fish eye texture coordinate
    vec2 fisheye_coord = vec2(radius * cos(theta), radius * sin(theta));

    // Re-scale final texture coordinate to range [0.0, 1.0]
    vec2 final_coord = 0.5 * (fisheye_coord + 1.0);

    FragColor = texture(image, final_coord);
}
