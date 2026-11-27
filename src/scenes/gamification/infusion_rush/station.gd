# res://src/scenes/gamification/infusion_rush/station.gd
# ---------------------------------------------------------------------------
# ESTACIÓN DE INFUSIÓN (equivalente al "horno" del Laboratorio 6)
# ---------------------------------------------------------------------------
# No decide nada sobre la taza: la taza controla su propia FSM y la
# estación solo reacciona al resultado cambiando su color.
# ---------------------------------------------------------------------------
extends Area2D

const GLOW_SHADER: Shader = preload("res://src/shaders/station_glow.gdshader")

@onready var sprite: Sprite2D = $Sprite2D

var ocupada: bool = false
## Laboratorio 12 (Reto 2): material de resplandor animado por TIME en la GPU.
var glow_material: ShaderMaterial

func _ready() -> void:
	glow_material = ShaderMaterial.new()
	glow_material.shader = GLOW_SHADER

func activate() -> void:
	ocupada = true
	sprite.modulate = Color(1.0, 0.85, 0.75)
	sprite.material = glow_material

func deactivate() -> void:
	ocupada = false
	sprite.modulate = Color.WHITE
	sprite.material = null
