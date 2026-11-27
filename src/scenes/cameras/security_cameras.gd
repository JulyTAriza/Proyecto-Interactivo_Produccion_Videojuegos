# res://src/scenes/cameras/security_cameras.gd
# ---------------------------------------------------------------------------
# Pantalla de monitoreo dentro de la aplicación (Laboratorio 13).
# ---------------------------------------------------------------------------
# Las cámaras se ejecutan dentro de un SubViewport: así controlan SOLO lo
# que se ve en el monitor y no desplazan la interfaz de MainApp (si la
# Camera2D estuviera en el viewport principal movería todo el lienzo).
# ---------------------------------------------------------------------------
extends Control

@onready var mundo: Node2D = $Monitor/SubViewport/Main
@onready var btn_volver: Button = $BtnVolver

func _ready() -> void:
	btn_volver.grab_focus.call_deferred()
