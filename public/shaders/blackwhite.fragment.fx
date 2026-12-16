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

    // Luminance: L = 0.299 * R + 0.587 * G + 0.114 * B
    float luminance = 0.299 * color.r + 0.587 * color.g + 0.114 * color.b;

    // Assign luminance to all 3 color components
    FragColor = vec4(luminance, luminance, luminance, color.a);
}
