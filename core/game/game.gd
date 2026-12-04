class_name Game
extends Node

@export_group("Debug")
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

@onready var pickuppables_manager: PickuppablesManager = %PickuppablesManager
@onready var checkpoint_manager: CheckpointManager = %CheckpointManager


func _ready() -> void:
	_load_systems()
	await _load_level()
	_load_player()


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"debug_quit"):
		get_tree().quit()

	if event.is_action_pressed(&"debug_reset"):
		_player.queue_free()
		_load_player()
		reset_physics_interpolation()


func _load_systems() -> void:
	pass


func _load_level() -> void:
	if _current_level:
		_current_level.queue_free()
		_current_level = null
		await get_tree().process_frame

	var level_to_load := override_level if override_level else LevelConfig.Level.LEVEL_ONE
	_current_level = LevelConfig.get_packed_level(level_to_load).instantiate()
	level_root.add_child(_current_level)

	_current_level.pickuppable_picked_up.connect(pickuppables_manager.handle_pick_up)
	_current_level.checkpoint_reached.connect(checkpoint_manager.set_data)


func _load_player() -> void:
	var checkpoint_data := checkpoint_manager.get_data()

	var spawn_position := checkpoint_data.get_spawn_position() if checkpoint_data \
			else _current_level.get_initial_spawn_position()

	_player = Player.spawn(spawn_position)
	_player.died.connect(_on_player_died)


func _on_player_died() -> void:
	_player.queue_free()
	_player = null
	_load_player()
