// res://src/shaders/camera_feed.gdshader
// ---------------------------------------------------------------------------
// SEÑAL DE CÁMARA DE SEGURIDAD (Laboratorios 12 y 13)
// ---------------------------------------------------------------------------
// Se aplica al SubViewportContainer que muestra lo que ve la cámara activa.
// Añade líneas de barrido que se desplazan con TIME, un leve ruido y una
// viñeta (oscurece las esquinas según la distancia al centro de UV).
shader_type canvas_item;

uniform float scanline_strength : hint_range(0.0, 0.5) = 0.12;
uniform float scanline_count : hint_range(50.0, 800.0) = 320.0;
uniform float noise_strength : hint_range(0.0, 0.2) = 0.04;
uniform float vignette_strength : hint_range(0.0, 2.0) = 0.9;

float ruido(vec2 p) {
	return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec4 c = COLOR;
	float linea = sin((UV.y + TIME * 0.03) * scanline_count * 3.14159);
	c.rgb -= scanline_strength * (0.5 + 0.5 * linea);
	c.rgb += (ruido(UV * 640.0 + TIME) - 0.5) * noise_strength;
	float d = distance(UV, vec2(0.5));
	c.rgb *= 1.0 - smoothstep(0.35, 0.85, d) * vignette_strength;
	c.rgb = mix(c.rgb, vec3(dot(c.rgb, vec3(0.3, 0.59, 0.11))), 0.25);
	COLOR = c;
}
