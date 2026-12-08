class_name Game
extends Node

## If [code]true[/code], no level introduction is shown.
@export var skip_intro := false
@export_group("Debug")
@export var activate_override := false
@export var override_level: LevelConfig.Level

var current_level: BaseLevel
var player: Player

@onready var level_root: Node3D = %LevelRoot
@onready var entity_root: Node3D = %EntityRoot
@onready var effects_root: Node3D = %EffectsRoot
@onready var hud_root: Control = %HUDRoot
@onready var pause_root: Control = %PauseRoot
@onready var transition_root: Control = %TransitionRoot
@onready var debug_root: Control = %DebugRoot

@onready var fade_transition: FadeTransition = %FadeTransition

@onready var pickuppables_manager: PickuppablesManager = %PickuppablesManager
@onready var persistence_manager: GamePersistenceManager = %GamePersistenceManager
@onready var crates_manager: CratesManager = %CratesManager
@onready var checkpoint_manager: CheckpointManager = %CheckpointManager
@onready var fsm: StateMachine = $StateMachine


func _ready() -> void:
	if not OS.is_debug_build():
		activate_override = false

	fsm.change_state(GameSetup)


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"debug_quit"):
		get_tree().quit()

#func _on_player_died() -> void:
#	GameManager.take_life()
#	game_persistence_manager.save_persistence(
#		LevelConfig.Level.LEVEL_ONE,
#		GameManager.lives,
#		GameManager.points,
#	)
#	await _load_level()
#	_load_player()
