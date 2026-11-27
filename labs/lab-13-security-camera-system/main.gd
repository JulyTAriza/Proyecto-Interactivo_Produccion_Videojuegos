# res://main.gd — SecurityCameraSystem (Laboratorio 13)
# Dos habitaciones lado a lado, cada una con su Camera2D hija. Los Tweens se
# crean una sola vez en _ready() y se repiten con set_loops(); los botones
# del CanvasLayer UI habilitan una cámara y deshabilitan las demás.
# Retos: patrón distinto con movimiento vertical y tercera habitación.
extends Node2D

@onready var camera_a: Camera2D = $RoomA/CameraA
@onready var camera_b: Camera2D = $RoomB/CameraB
@onready var camera_c: Camera2D = $RoomC/CameraC
@onready var btn_camera_a: Button = $UI/BtnCameraA
@onready var btn_camera_b: Button = $UI/BtnCameraB
@onready var btn_camera_c: Button = $UI/BtnCameraC

func _ready() -> void:
	animate_camera_a()
	animate_camera_b()
	animate_camera_c()
	btn_camera_a.pressed.connect(_on_camera_a_pressed)
	btn_camera_b.pressed.connect(_on_camera_b_pressed)
	btn_camera_c.pressed.connect(_on_camera_c_pressed)

func animate_camera_a() -> void:
	var tween := create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(camera_a, "position:x", -480.0, 4.0)
	tween.tween_property(camera_a, "position:x", 480.0, 4.0)

func animate_camera_b() -> void:
	var tween := create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(camera_b, "position:x", -480.0, 5.0)
	tween.tween_property(camera_b, "position:x", 480.0, 5.0)

# Reto 1 + Reto 2: tercera habitación con recorrido horizontal y vertical.
func animate_camera_c() -> void:
	var tween := create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(camera_c, "position:x", -400.0, 6.0)
	tween.tween_property(camera_c, "position:x", 400.0, 6.0)
	var vertical := create_tween().set_loops()
	vertical.set_trans(Tween.TRANS_SINE)
	vertical.set_ease(Tween.EASE_IN_OUT)
	vertical.tween_property(camera_c, "position:y", -180.0, 3.5)
	vertical.tween_property(camera_c, "position:y", 180.0, 3.5)

func _on_camera_a_pressed() -> void:
	camera_a.enabled = true
	camera_b.enabled = false
	camera_c.enabled = false

func _on_camera_b_pressed() -> void:
	camera_a.enabled = false
	camera_b.enabled = true
	camera_c.enabled = false

func _on_camera_c_pressed() -> void:
	camera_a.enabled = false
	camera_b.enabled = false
	camera_c.enabled = true
