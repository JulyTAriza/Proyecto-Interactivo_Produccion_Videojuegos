# res://tests/test_shader_effects.gd
# ---------------------------------------------------------------------------
# Pruebas de la integración de shaders con la FSM de la taza (Laboratorio 12).
# ---------------------------------------------------------------------------
extends GdUnitTestSuite

const CS = preload("res://src/scenes/gamification/infusion_rush/cup.gd").CupState
const ESCENA: String = "res://src/scenes/gamification/infusion_rush/infusion_rush_main.tscn"

func before_test() -> void:
	GlobalManager.intentos_sesion = {}

func _preparar() -> Array:
	var runner: GdUnitSceneRunner = scene_runner(ESCENA)
	var juego: Node = runner.scene()
	juego.get_node("InfusionHelper").detenido = true
	return [runner, juego, juego.get_node("MesaSuperior").get_child(2)]

## Los recursos de shader cargan y el material térmico se guarda al iniciar.
func test_shader_resources_are_loaded() -> void:
	var datos: Array = _preparar()
	var taza: Node = datos[2]
	assert_object(taza.heat_material).is_not_null()
	assert_str(taza.heat_material.shader.resource_path).is_equal("res://src/shaders/cup_heat.gdshader")
	assert_str((taza.outline_sprite.material as ShaderMaterial).shader.resource_path).is_equal("res://src/shaders/cup_outline.gdshader")
	assert_object(taza.sprite.material).is_null()
	assert_bool(taza.outline_sprite.visible).is_false()

## El contorno aparece con el puntero encima y cambia de color según el estado.
func test_outline_follows_hover_and_state() -> void:
	var datos: Array = _preparar()
	var taza: Node = datos[2]
	taza._on_mouse_entered()
	assert_bool(taza.outline_sprite.visible).is_true()
	var color_fria: Color = taza.outline_sprite.material.get_shader_parameter("outline_color")
	assert_object(color_fria).is_equal(taza.COLOR_CONTORNO[CS.FRIA])
	taza._on_mouse_exited()
	assert_bool(taza.outline_sprite.visible).is_false()
	taza.change_state(CS.DISPONIBLE)
	taza.change_state(CS.ARRASTRANDO)
	taza._on_mouse_entered()
	assert_bool(taza.outline_sprite.visible).is_false()   # ARRASTRANDO no es interactuable

## La distorsión por calor solo existe durante INFUSIONANDO; la estación brilla.
func test_heat_only_while_brewing_and_station_glow() -> void:
	var datos: Array = _preparar()
	var runner: GdUnitSceneRunner = datos[0]
	var juego: Node = datos[1]
	var taza: Node = datos[2]
	var estacion: Area2D = juego.get_node("EstacionA")
	taza.change_state(CS.DISPONIBLE)
	taza.change_state(CS.ARRASTRANDO)
	taza.bloqueada = true
	taza.global_position = estacion.global_position
	await runner.simulate_frames(3, 16)
	taza.bloqueada = false
	taza.release_cup()
	assert_int(taza.current_state).is_equal(CS.INFUSIONANDO)
	assert_object(taza.sprite.material).is_same(taza.heat_material)
	assert_object(estacion.sprite.material).is_same(estacion.glow_material)
	taza.timer.start(0.05)
	await runner.simulate_frames(10, 16)
	assert_int(taza.current_state).is_equal(CS.LISTA)
	assert_object(taza.sprite.material).is_null()
	assert_object(estacion.sprite.material).is_null()
