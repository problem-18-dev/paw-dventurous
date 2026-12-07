class_name Game
extends Node

@export_group("Debug")
@export var activate_override := false
@export var override_level: LevelConfig.Level

var _current_level: BaseLevel
var _player: Player

@onready var level_root: Node3D = %LevelRoot
@onready var entity_root: Node3D = %EntityRoot
@onready var effects_root: Node3D = %EffectsRoot
@onready var hud_root: Control = %HUDRoot
@onready var pause_root: Control = %PauseRoot
@onready var transition_root: Control = %TransitionRoot
@onready var debug_root: Control = %DebugRoot

@onready var fade_transition: FadeTransition = %FadeTransition

@onready var pickuppables_manager: PickuppablesManager = %PickuppablesManager
@onready var game_persistence_manager: GamePersistenceManager = %GamePersistenceManager
@onready var crates_manager: CratesManager = %CratesManager
@onready var checkpoint_manager: CheckpointManager = %CheckpointManager


func _ready() -> void:
	if not OS.is_debug_build():
		activate_override = false

	_load_systems()
	await _load_level()
	_load_player()
	fade_transition.fade_in()


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"debug_quit"):
		get_tree().quit()

	if event.is_action_pressed(&"debug_reset"):
		game_persistence_manager.save_persistence(
			LevelConfig.Level.LEVEL_ONE,
			GameManager.lives,
			GameManager.points,
		)


func _load_systems() -> void:
	game_persistence_manager.load_persistence()
	checkpoint_manager.clear()
	crates_manager.clear()
	_set_game_manager()


func _load_level() -> void:
	if _current_level:
		_current_level.queue_free()
		_current_level = null
		await get_tree().process_frame

	var level_to_load := game_persistence_manager.get_persistence().level
	if activate_override and override_level:
		level_to_load = override_level

	_current_level = LevelConfig.get_packed_level(level_to_load).instantiate()
	level_root.add_child(_current_level)

	_current_level.replace_random_crates(crates_manager.get_rolled_crates())

	_current_level.pickuppable_picked_up.connect(pickuppables_manager.handle_pick_up)
	_current_level.random_crate_rolled.connect(crates_manager.mark_crate_rolled)
	_current_level.checkpoint_reached.connect(checkpoint_manager.set_data)


func _load_player() -> void:
	if _player:
		_player.queue_free()
		_player = null

	var checkpoint_data := checkpoint_manager.get_data()
	var spawn_position := checkpoint_data.get_spawn_position() if checkpoint_data \
			else _current_level.get_initial_spawn_position()

	_player = Player.spawn(spawn_position)
	_player.died.connect(_on_player_died, CONNECT_ONE_SHOT)


func _set_game_manager() -> void:
	var game_persistence := game_persistence_manager.get_persistence()

	GameManager.set_lives(game_persistence.lives)
	GameManager.set_points(game_persistence.score)


func _on_player_died() -> void:
	GameManager.take_life()
	game_persistence_manager.save_persistence(
		LevelConfig.Level.LEVEL_ONE,
		GameManager.lives,
		GameManager.points,
	)
	await _load_level()
	_load_player()
