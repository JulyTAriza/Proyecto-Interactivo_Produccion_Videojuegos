# res://tests/test_security_cameras.gd
# ---------------------------------------------------------------------------
# Pruebas del sistema de cámaras (Laboratorio 13).
# ---------------------------------------------------------------------------
extends GdUnitTestSuite

const ESCENA: String = "res://src/scenes/cameras/camera_world.tscn"

func _activas(mundo: Node) -> int:
	var n: int = 0
	for cam: Camera2D in [mundo.camera_a, mundo.camera_b, mundo.camera_c]:
		if cam.enabled:
			n += 1
	return n

## Al iniciar solo CAM 01 está habilitada.
func test_only_camera_a_enabled_at_start() -> void:
	var runner: GdUnitSceneRunner = scene_runner(ESCENA)
	var mundo: Node = runner.scene()
	await runner.simulate_frames(2)
	assert_bool(mundo.camera_a.enabled).is_true()
	assert_int(_activas(mundo)).is_equal(1)

## Los botones alternan la cámara y siempre queda una sola activa.
func test_buttons_switch_camera() -> void:
	var runner: GdUnitSceneRunner = scene_runner(ESCENA)
	var mundo: Node = runner.scene()
	mundo.btn_camera_b.pressed.emit()
	assert_bool(mundo.camera_b.enabled).is_true()
	assert_int(_activas(mundo)).is_equal(1)
	mundo.btn_camera_c.pressed.emit()
	assert_bool(mundo.camera_c.enabled).is_true()
	assert_int(_activas(mundo)).is_equal(1)
	assert_str(mundo.lbl_rec.text).contains("CAM 03")

## Las cámaras se mueven solas y su animación NO se reinicia al cambiar.
func test_pan_continues_while_switching() -> void:
	var runner: GdUnitSceneRunner = scene_runner(ESCENA)
	var mundo: Node = runner.scene()
	await runner.simulate_frames(60, 16)
	var x_b: float = mundo.camera_b.position.x
	assert_float(absf(mundo.camera_a.position.x)).is_greater(1.0)
	assert_float(absf(x_b)).is_greater(1.0)   # B se mueve aunque esté deshabilitada
	mundo.btn_camera_b.pressed.emit()
	await runner.simulate_frames(1, 16)
	assert_float(absf(mundo.camera_b.position.x - x_b)).is_less(20.0)  # continúa, no salta a 0
	assert_float(absf(mundo.camera_c.position.y)).is_greater(1.0)       # reto: movimiento vertical

## Los extremos del recorrido mantienen la vista dentro de la imagen.
func test_pan_limits_stay_inside_background() -> void:
	var runner: GdUnitSceneRunner = scene_runner(ESCENA)
	var mundo: Node = runner.scene()
	var mitad_vista: float = mundo.get_viewport().get_visible_rect().size.x / mundo.camera_a.zoom.x / 2.0
	var mitad_fondo: float = mundo.get_node("RoomA").texture.get_width() / 2.0
	assert_float(480.0 + mitad_vista).is_less_equal(mitad_fondo + 0.5)
