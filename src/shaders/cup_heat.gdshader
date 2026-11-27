// res://src/shaders/cup_heat.gdshader
// ---------------------------------------------------------------------------
// DISTORSIÓN POR CALOR (Laboratorio 12)
// ---------------------------------------------------------------------------
// No mueve la taza: cambia DÓNDE se consulta la textura. Una onda sin()
// que depende de la fila (UV.y) y del tiempo (TIME) desplaza la coordenada
// UV.x de muestreo, produciendo una ondulación animada. Es una
// representación estilizada del vapor, no una simulación física.
shader_type canvas_item;

uniform float distortion_strength : hint_range(0.0, 0.05) = 0.012;
uniform float wave_frequency : hint_range(1.0, 80.0) = 24.0;
uniform float wave_speed : hint_range(0.0, 10.0) = 3.0;

// En Godot 4, dentro de fragment() COLOR ya llega multiplicado por la
// textura. Si se multiplica otra vez por texture() el color queda "al
// cuadrado" (más oscuro). Por eso la modulación del sprite se captura en
// vertex() y se usa esa en lugar de COLOR.
varying vec4 modulacion;

void vertex() {
	modulacion = COLOR;
}

void fragment() {
	vec2 distorted_uv = UV;
	float wave = sin(UV.y * wave_frequency + TIME * wave_speed);
	distorted_uv.x += wave * distortion_strength;
	// Se multiplica por la modulación del sprite para conservar el color de
	// progreso de la infusión.
	COLOR = texture(TEXTURE, distorted_uv) * modulacion;
}
