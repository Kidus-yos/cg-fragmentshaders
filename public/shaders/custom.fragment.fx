#version 300 es
precision mediump float;

// Custom filter: Night Vision
// Green-tinted luminance image with animated static (noise)
// and darkened edges, like looking through night vision goggles.

// Input
in vec2 model_uv;

// Uniforms
uniform float time;
uniform sampler2D image;

// Output
out vec4 FragColor;

// Pseudo-random number in [0.0, 1.0) based on a 2D seed
float random(vec2 seed) {
    return fract(sin(dot(seed, vec2(12.9898, 78.233))) * 43758.5453);
}

void main() {
    // Sample the original color
    vec4 color = texture(image, model_uv);

    // Luminance (same as the black & white filter)
    float luminance = 0.299 * color.r + 0.587 * color.g + 0.114 * color.b;

    // Brighten a bit - night vision amplifies the available light
    luminance = clamp(luminance * 1.4, 0.0, 1.0);

    // Animated static: a new random value per pixel each frame
    float noise = random(model_uv * 500.0 + fract(time) * 100.0);
    luminance += (noise - 0.5) * 0.25;

    // Darken the edges (vignette) using distance from the center
    vec2 coord = model_uv * 2.0 - 1.0;
    float radius = length(coord);
    float vignette = clamp(1.2 - radius * radius * 0.7, 0.0, 1.0);
    luminance *= vignette;

    // Tint green instead of gray
    vec3 green = vec3(0.1, 1.0, 0.1) * luminance;

    FragColor = vec4(green, color.a);
}
