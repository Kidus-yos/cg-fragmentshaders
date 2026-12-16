#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform float time;
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Scale and translate texture coordinate to range [-1.0, 1.0]
    vec2 coord = model_uv * 2.0 - 1.0;

    // Radius = magnitude of texture coordinate
    float radius = length(coord);

    // Texture coordinate offset
    vec2 offset = coord * (sin(radius * 30.0 - time * 5.0) + 0.5) / 60.0;

    // Final texture coordinate = original texture coordinate + offset
    vec2 final_coord = model_uv + offset;

    FragColor = texture(image, final_coord);
}
