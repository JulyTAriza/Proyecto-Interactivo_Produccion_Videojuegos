// res://src/shaders/station_glow.gdshader
// ---------------------------------------------------------------------------
// RESPLANDOR DE LA ESTACIÓN (Laboratorio 12 — Reto 2)
// ---------------------------------------------------------------------------
// Mientras hay una taza infusionando, la estación usa este material. La
// intensidad oscila con sin(TIME): la animación corre en la GPU y GDScript
// no tiene que actualizar ningún parámetro en cada fotograma; solo asigna
// o retira el material (activate / deactivate).
shader_type canvas_item;

uniform vec4 glow_color : source_color = vec4(1.0, 0.55, 0.2, 1.0);
uniform float glow_strength : hint_range(0.0, 1.0) = 0.45;
uniform float pulse_speed : hint_range(0.1, 10.0) = 3.0;

void fragment() {
	// COLOR ya trae textura * modulación (Godot 4): se usa directamente.
	vec4 base = COLOR;
	float pulse = 0.5 + 0.5 * sin(TIME * pulse_speed);
	// Más brillo en la parte baja de la estación (donde está el "fuego").
	float zona = smoothstep(0.35, 1.0, UV.y);
	vec3 brillo = glow_color.rgb * glow_strength * pulse * (0.4 + 0.6 * zona);
	COLOR = vec4(base.rgb + brillo * base.a, base.a);
}
