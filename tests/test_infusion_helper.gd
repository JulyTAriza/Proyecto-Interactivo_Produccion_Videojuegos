# res://tests/test_infusion_helper.gd
# ---------------------------------------------------------------------------
# Pruebas del agente autónomo de Infusión Rush (Laboratorio 11).
# ---------------------------------------------------------------------------
extends GdUnitTestSuite

const CS = preload("res://src/scenes/gamification/infusion_rush/cup.gd").CupState
const AS = preload("res://src/scenes/gamification/infusion_rush/infusion_helper.gd").AgentState
const ESCENA: String = "res://src/scenes/gamification/infusion_rush/infusion_rush_main.tscn"

func before_test() -> void:
	GlobalManager.intentos_sesion = {}

func after_test() -> void:
	GlobalManager.intentos_sesion = {}

## La taza expone la interfaz programática y solo la acepta en FRIA o INFUSIONANDO.
func test_interact_agent_only_in_valid_states() -> void:
	var runner: GdUnitSceneRunner = scene_runner(ESCENA)
	var juego: Node = runner.scene()
	juego.get_node("InfusionHelper").detenido = true
	var taza: Node = juego.get_node("MesaSuperior").get_child(2)
	var antes: float = taza.timer.time_left
	assert_bool(taza.interact_agent()).is_true()
	assert_float(taza.timer.time_left).is_less(antes)
	taza.change_state(CS.DISPONIBLE)
	assert_bool(taza.interact_agent()).is_false()

## Reglas de decisión del agente.
func test_valid_target_rules() -> void:
	var runner: GdUnitSceneRunner = scene_runner(ESCENA)
	var juego: Node = runner.scene()
	var ayudante: Node = juego.get_node("InfusionHelper")
	ayudante.detenido = true
	var taza: Node = juego.get_node("MesaSuperior").get_child(2)
	assert_bool(ayudante.is_valid_target(taza)).is_true()       # FRIA
	assert_bool(ayudante.is_valid_target(null)).is_false()
	assert_bool(ayudante.is_valid_target(juego.get_node("EstacionA"))).is_false()  # no expone interact_agent
	taza.change_state(CS.DISPONIBLE)
	assert_bool(ayudante.is_valid_target(taza)).is_false()

## Sin órdenes del jugador, el agente percibe una taza, se acerca e interactúa.
func test_agent_perceives_moves_and_interacts() -> void:
	var runner: GdUnitSceneRunner = scene_runner(ESCENA)
	var ayudante: Node = runner.scene().get_node("InfusionHelper")
	var estados_vistos: Dictionary = {}
	var frames: int = 0
	while ayudante.interacciones == 0 and frames < 60 * 30:
		await runner.simulate_frames(1, 16)
		estados_vistos[ayudante.current_state] = true
		frames += 1
	assert_int(ayudante.interacciones).is_greater(0)
	assert_bool(estados_vistos.has(AS.MOVIENDOSE)).is_true()
	assert_bool(estados_vistos.has(AS.INTERACTUANDO)).is_true()
	assert_float(ayudante.energy).is_less(ayudante.energy_max)

## Sin energía deja de actuar, se recupera y vuelve a buscar.
func test_energy_depletion_and_recovery() -> void:
	var runner: GdUnitSceneRunner = scene_runner(ESCENA)
	var ayudante: Node = runner.scene().get_node("InfusionHelper")
	ayudante.energy = 0.5
	ayudante.energy_regen = 400.0
	await runner.simulate_frames(15, 16)
	# Con 0,5 de energía se agota y pasa a SIN_ENERGIA; con la regeneración
	# alta se recupera y regresa a BUSCANDO.
	var frames: int = 0
	var vio_sin_energia: bool = ayudante.current_state == AS.SIN_ENERGIA
	while frames < 120 and not (vio_sin_energia and ayudante.current_state == AS.BUSCANDO):
		await runner.simulate_frames(1, 16)
		if ayudante.current_state == AS.SIN_ENERGIA:
			vio_sin_energia = true
		frames += 1
	assert_bool(vio_sin_energia).is_true()
	assert_int(ayudante.current_state).is_equal(AS.BUSCANDO)
	assert_float(ayudante.energy).is_equal(ayudante.energy_max)
	assert_float(ayudante.energy_bar.value).is_equal(ayudante.energy_max)
