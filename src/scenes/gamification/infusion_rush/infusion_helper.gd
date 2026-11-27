# res://src/scenes/gamification/infusion_rush/infusion_helper.gd
# ---------------------------------------------------------------------------
# AYUDANTE AUTÓNOMO DE INFUSIÓN RUSH (Laboratorio 11)
# ---------------------------------------------------------------------------
# Agente de IA clásica basado en reglas, organizado en tres etapas:
#   PERCEPCIÓN : un RayCast2D que gira y consulta qué objeto intersecta.
#   DECISIÓN   : is_valid_target() aplica las reglas (la taza debe exponer
#                interact_agent() y estar FRIA o INFUSIONANDO) y la FSM
#                elige el siguiente comportamiento.
#   ACCIÓN     : se desplaza hacia la taza y llama a interact_agent(), la
#                misma lógica que usa el clic del jugador (handle_click()).
# La energía limita cuánto puede ayudar: se gasta al buscar, al moverse y
# en cada interacción, y se recupera en SIN_ENERGIA.
#
#   BUSCANDO --(rayo detecta taza válida y hay energía)--> MOVIENDOSE
#   MOVIENDOSE --(llega a interact_distance)--> INTERACTUANDO
#   MOVIENDOSE / INTERACTUANDO --(objetivo inválido)--> BUSCANDO
#   cualquiera --(energía = 0)--> SIN_ENERGIA --(energía llena)--> BUSCANDO
# ---------------------------------------------------------------------------
extends Node2D

const CupState = preload("res://src/scenes/gamification/infusion_rush/cup.gd").CupState

enum AgentState { BUSCANDO, MOVIENDOSE, INTERACTUANDO, SIN_ENERGIA }

@export var speed: float = 120.0
@export var interact_distance: float = 60.0
@export var interact_cooldown: float = 0.35
@export var energy_max: float = 100.0
@export var energy_drain: float = 3.0
@export var energy_cost: float = 10.0
@export var energy_regen: float = 20.0
@export var scan_speed: float = 3.0
@export var ray_length: float = 2000.0
## Zona en la que el ayudante puede deambular (no sale de la pantalla).
@export var area_juego: Rect2 = Rect2(60, 140, 1030, 440)

@onready var sprite: Sprite2D = $Sprite
@onready var raycast: RayCast2D = $RayCast2D
@onready var energy_bar: ProgressBar = $EnergyBar
@onready var energy_fill: StyleBoxFlat = StyleBoxFlat.new()

var current_state: AgentState = AgentState.BUSCANDO
var target: Node2D = null
var cooldown: float = 0.0
var energy: float = 0.0
var wander_timer: float = 0.0
var wander_dir: Vector2 = Vector2.RIGHT
var scan_angle: float = 0.0
## Contador de interacciones exitosas (útil para evidencias y pruebas).
var interacciones: int = 0
## Se activa cuando la partida termina para que el ayudante se detenga.
var detenido: bool = false

func _ready() -> void:
	energy = energy_max
	wander_timer = randf_range(1.0, 3.0)
	raycast.target_position = Vector2(ray_length, 0.0)
	energy_bar.min_value = 0.0
	energy_bar.max_value = energy_max
	energy_bar.value = energy
	energy_fill.set_corner_radius_all(3)
	energy_bar.add_theme_stylebox_override("fill", energy_fill)
	update_energy_bar()
	transition_state(AgentState.BUSCANDO)

func _physics_process(delta: float) -> void:
	if detenido:
		return
	cooldown = maxf(cooldown - delta, 0.0)
	match current_state:
		AgentState.BUSCANDO:
			process_buscando(delta)
		AgentState.MOVIENDOSE:
			process_moviendo(delta)
		AgentState.INTERACTUANDO:
			process_interactuando()
		AgentState.SIN_ENERGIA:
			process_sin_energia(delta)
	update_energy_bar()

## Cambia de estado y comunica el estado con el color del sprite.
func transition_state(new_state: AgentState) -> void:
	current_state = new_state
	match current_state:
		AgentState.BUSCANDO:
			sprite.modulate = Color(1.0, 0.8, 0.2, 1.0)    # amarillo
		AgentState.MOVIENDOSE:
			sprite.modulate = Color(0.2, 0.8, 1.0, 1.0)    # azul
		AgentState.INTERACTUANDO:
			sprite.modulate = Color(0.8, 0.8, 0.2, 1.0)    # amarillo claro
		AgentState.SIN_ENERGIA:
			sprite.modulate = Color(0.25, 0.25, 0.25, 1.0) # gris

# ---------------------------------------------------------------------------
# Decisión: reglas para elegir un objetivo
# ---------------------------------------------------------------------------

func is_valid_target(cup: Node2D) -> bool:
	if cup == null or not is_instance_valid(cup):
		return false
	if not cup.has_method("interact_agent"):
		return false
	if cup.get("bloqueada"):
		return false
	return cup.current_state == CupState.FRIA or cup.current_state == CupState.INFUSIONANDO

# ---------------------------------------------------------------------------
# Comportamiento de cada estado
# ---------------------------------------------------------------------------

func process_buscando(delta: float) -> void:
	energy = maxf(energy - energy_drain * 0.5 * delta, 0.0)
	if energy <= 0.0:
		transition_state(AgentState.SIN_ENERGIA)
		return
	wander_timer -= delta
	if wander_timer <= 0.0:
		wander_timer = randf_range(1.0, 3.0)
		wander_dir = Vector2.from_angle(randf() * TAU)
	global_position += wander_dir * speed * 0.4 * delta
	_mantener_en_area()
	# Percepción: el rayo gira y consulta el primer objeto que intersecta.
	scan_angle = fmod(scan_angle + scan_speed * delta, TAU)
	raycast.rotation = scan_angle
	sprite.rotation = scan_angle + PI / 2.0
	var collider: Object = raycast.get_collider()
	if collider is Node2D and is_valid_target(collider) and energy >= energy_cost:
		target = collider
		transition_state(AgentState.MOVIENDOSE)

func process_moviendo(delta: float) -> void:
	energy = maxf(energy - energy_drain * delta, 0.0)
	if energy <= 0.0:
		transition_state(AgentState.SIN_ENERGIA)
		return
	if not is_valid_target(target):
		target = null
		transition_state(AgentState.BUSCANDO)
		return
	var dir: Vector2 = target.global_position - global_position
	sprite.rotation = dir.angle() + PI / 2.0
	if dir.length() <= interact_distance:
		transition_state(AgentState.INTERACTUANDO)
		return
	global_position += dir.normalized() * speed * delta

func process_interactuando() -> void:
	if not is_valid_target(target):
		target = null
		transition_state(AgentState.BUSCANDO)
		return
	if cooldown <= 0.0:
		var interacted: bool = target.interact_agent()
		if interacted:
			sprite.frame = 1 - sprite.frame
			energy = maxf(energy - energy_cost, 0.0)
			cooldown = interact_cooldown
			interacciones += 1
		if energy <= 0.0:
			transition_state(AgentState.SIN_ENERGIA)

func process_sin_energia(delta: float) -> void:
	energy = minf(energy + energy_regen * 0.5 * delta, energy_max)
	if energy >= energy_max:
		target = null
		transition_state(AgentState.BUSCANDO)

# ---------------------------------------------------------------------------
# Representación del recurso interno (no forma parte de la FSM)
# ---------------------------------------------------------------------------

func update_energy_bar() -> void:
	energy_bar.max_value = energy_max
	energy_bar.value = clampf(energy, 0.0, energy_max)
	var ratio: float = energy_bar.value / energy_max
	energy_fill.bg_color = Color(0.2, 0.9, 0.3).lerp(Color(0.9, 0.2, 0.1), 1.0 - ratio)

## Mejora propia: al deambular rebota en los bordes de la zona de juego.
func _mantener_en_area() -> void:
	if not area_juego.has_point(global_position):
		global_position = global_position.clamp(area_juego.position, area_juego.end)
		wander_dir = (area_juego.get_center() - global_position).normalized()

func detener() -> void:
	detenido = true
	target = null
	transition_state(AgentState.SIN_ENERGIA)
