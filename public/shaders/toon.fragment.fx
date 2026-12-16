#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Sample the original color
    vec4 color = texture(image, model_uv);

    // Round each color component to one of 5 levels (0.0, 0.25, 0.5, 0.75, 1.0)
    // by multiplying by 4.0, rounding, then dividing by 4.0
    vec3 toon = round(color.rgb * 4.0) / 4.0;

    FragColor = vec4(toon, color.a);
}
