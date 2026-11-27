# res://src/scenes/cameras/camera_world.gd
# ---------------------------------------------------------------------------
# SISTEMA DE CÁMARAS DE VIGILANCIA (Laboratorio 13)
# ---------------------------------------------------------------------------
# Tres habitaciones (Sprite2D con fondos panorámicos de 1920 x 960) están
# lado a lado en el mundo 2D. Cada una tiene su Camera2D como hija, por lo
# que la posición de la cámara es RELATIVA a su habitación.
#
# - Los Tweens de las cámaras se crean UNA sola vez en _ready() con
#   set_loops(): siguen moviéndose aunque la cámara no esté activa, así que
#   al volver a una cámara esta continúa donde iba (no se reinicia).
# - Solo una cámara tiene enabled = true; es la que controla el viewport.
# - Los botones viven en un CanvasLayer: se posicionan en coordenadas de
#   pantalla y no se mueven con las cámaras.
# ---------------------------------------------------------------------------
extends Node2D

## Ancho de referencia de la guía. Si el viewport es más grande (p. ej.
## dentro del juego), se ajusta el zoom para encuadrar la misma región.
const ANCHO_REFERENCIA: float = 960.0
const NOMBRES: Array[String] = ["Sala de estudio", "Cocina", "Sala de descanso"]

@onready var camera_a: Camera2D = $RoomA/CameraA
@onready var camera_b: Camera2D = $RoomB/CameraB
@onready var camera_c: Camera2D = $RoomC/CameraC
@onready var btn_camera_a: Button = $UI/Panel/HBox/BtnCameraA
@onready var btn_camera_b: Button = $UI/Panel/HBox/BtnCameraB
@onready var btn_camera_c: Button = $UI/Panel/HBox/BtnCameraC
@onready var lbl_rec: Label = $UI/Panel/LblRec
@onready var lbl_hora: Label = $UI/Panel/LblHora

var camara_activa: int = 0
var tiempo: float = 0.0

func _ready() -> void:
	var zoom: float = get_viewport().get_visible_rect().size.x / ANCHO_REFERENCIA
	for cam: Camera2D in [camera_a, camera_b, camera_c]:
		cam.zoom = Vector2(zoom, zoom)
	animate_camera_a()
	animate_camera_b()
	animate_camera_c()
	btn_camera_a.pressed.connect(_on_camera_a_pressed)
	btn_camera_b.pressed.connect(_on_camera_b_pressed)
	btn_camera_c.pressed.connect(_on_camera_c_pressed)
	_on_camera_a_pressed()

func animate_camera_a() -> void:
	var tween: Tween = create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(camera_a, "position:x", -480.0, 4.0)
	tween.tween_property(camera_a, "position:x", 480.0, 4.0)

func animate_camera_b() -> void:
	var tween: Tween = create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(camera_b, "position:x", -480.0, 5.0)
	tween.tween_property(camera_b, "position:x", 480.0, 5.0)

## Reto 1 y Reto 2: tercera habitación con un patrón diferente que combina
## movimiento horizontal y vertical (dos Tweens independientes en bucle).
func animate_camera_c() -> void:
	var horizontal: Tween = create_tween().set_loops()
	horizontal.set_trans(Tween.TRANS_SINE)
	horizontal.set_ease(Tween.EASE_IN_OUT)
	horizontal.tween_property(camera_c, "position:x", -400.0, 6.0)
	horizontal.tween_interval(1.0)
	horizontal.tween_property(camera_c, "position:x", 400.0, 6.0)
	horizontal.tween_interval(1.0)
	var vertical: Tween = create_tween().set_loops()
	vertical.set_trans(Tween.TRANS_SINE)
	vertical.set_ease(Tween.EASE_IN_OUT)
	vertical.tween_property(camera_c, "position:y", -180.0, 3.5)
	vertical.tween_property(camera_c, "position:y", 180.0, 3.5)

func _on_camera_a_pressed() -> void:
	_activar(0)

func _on_camera_b_pressed() -> void:
	_activar(1)

func _on_camera_c_pressed() -> void:
	_activar(2)

## Habilita una sola cámara: así no compiten por el control del viewport.
func _activar(indice: int) -> void:
	camara_activa = indice
	camera_a.enabled = indice == 0
	camera_b.enabled = indice == 1
	camera_c.enabled = indice == 2
	lbl_rec.text = "● REC   CAM 0%d — %s" % [indice + 1, NOMBRES[indice]]
	for i in 3:
		var btn: Button = [btn_camera_a, btn_camera_b, btn_camera_c][i]
		btn.set_pressed_no_signal(i == indice)

func _process(delta: float) -> void:
	tiempo += delta
	# El punto rojo de REC parpadea cada medio segundo.
	lbl_rec.modulate.a = 1.0 if fmod(tiempo, 1.0) < 0.5 else 0.75
	lbl_hora.text = Time.get_time_string_from_system()

func camara_actual() -> Camera2D:
	return [camera_a, camera_b, camera_c][camara_activa]
