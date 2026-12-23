#version 460 core
#include <flutter/runtime_effect.glsl>

// Ink soaking into paper: a noisy front that grows from uOrigin, with the
// darker rim that real ink leaves where it stops wicking.
uniform vec2 uSize;
uniform vec2 uOrigin;
uniform float uT;
uniform vec3 uColor;

out vec4 fragColor;

float hash(vec2 p) {
  p = fract(p * vec2(123.34, 456.21));
  p += dot(p, p + 45.32);
  return fract(p.x * p.y);
}

float noise(vec2 p) {
  vec2 i = floor(p);
  vec2 f = fract(p);
  vec2 u = f * f * (3.0 - 2.0 * f);
  return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), u.x),
             mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), u.x), u.y);
}

float fbm(vec2 p) {
  float v = 0.0;
  float a = 0.5;
  for (int i = 0; i < 4; i++) {
    v += a * noise(p);
    p = p * 2.03 + vec2(17.1, 9.2);
    a *= 0.5;
  }
  return v;
}

void main() {
  vec2 p = FlutterFragCoord().xy;
  float unit = max(uSize.x, uSize.y);
  float r = length(p - uOrigin) / unit;
  vec2 q = p / unit * 5.0;
  float n = fbm(q + fbm(q * 1.6) * 1.6);
  float front = uT * 1.75 - r + (n - 0.5) * 0.62 * smoothstep(0.0, 0.3, uT);
  float a = smoothstep(0.0, 0.006, front) * step(0.0001, uT);
  float rim = (1.0 - smoothstep(0.0, 0.07, front)) * 0.34;
  float body = (n - 0.5) * 0.10 * (1.0 - smoothstep(0.7, 1.0, uT));
  vec3 c = uColor * (1.0 - rim) + body;
  fragColor = vec4(clamp(c, 0.0, 1.0) * a, a);
}
