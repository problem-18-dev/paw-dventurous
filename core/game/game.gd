class_name Game
extends Node

@export_group("Debug")
@export var override_level: LevelConfig.Level

var _current_level: BaseLevel
var _player: Player

@onready var level_root: Node3D = %LevelRoot
@onready var entity_root: Node3D = %EntityRoot
@onready var hud_root: Control = %HUDRoot
@onready var pause_root: Control = %PauseRoot
@onready var transition_root: Control = %TransitionRoot
@onready var debug_root: Control = %DebugRoot

@onready var pickuppables_manager: PickuppablesManager = %PickuppablesManager


func _ready() -> void:
	_load_systems()
	_load_level()
	_load_player()


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"debug_quit"):
		get_tree().quit()

	if event.is_action_pressed(&"attack"):
		_player.queue_free()
		_player = null

		_load_player()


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


func _load_player() -> void:
	var spawn_position := _current_level.get_spawn_position()
	_player = SceneConfig.get_packed_scene(SceneConfig.Scene.PLAYER).instantiate()
	entity_root.add_child(_player)

	_player.global_position = spawn_position
	reset_physics_interpolation()
