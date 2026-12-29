class_name Game
extends Node

const UID := "uid://bni0yp1s2pckh"

## The order of levels to play.
@export var levels: Array[LevelConfig.Level]
@export_group("Debug")
## If [code]true[/code], no level introduction is shown.
@export var skip_intro := false
## If [code]true[/code], override played level to [member override_level].
@export var activate_override := false
## Which level to use for override.
@export var override_level: LevelConfig.Level

var current_hud: Control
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
@onready var claim_manager: ClaimManager = %ClaimManager
@onready var particles_manager: ParticlesManager = %ParticlesManager
@onready var level_loader: LevelLoader = %LevelLoader
@onready var fsm: StateMachine = $StateMachine


func _ready() -> void:
	if not OS.is_debug_build():
		activate_override = false
		skip_intro = false

	if activate_override and override_level == LevelConfig.Level.LEVEL_SUMMARY:
		fsm.change_state(GameFinish, { "fade": GameFinish.NO_FADE })
		return

	fsm.change_state(GamePreload)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"debug_quit"):
		get_tree().quit()

	if event.is_action_pressed(&"pause"):
		get_tree().change_scene_to_file(MainMenu.UID)


## Returns [code]true[/code] if there's a level after the current one
func has_next_level() -> bool:
	var current_index := levels.find(level_loader.current_level_id)
	return current_index < levels.size() - 1


## Returns the next level. Make sure to check with [method has_next_level] first.
func get_next_level() -> LevelConfig.Level:
	var current_index := levels.find(level_loader.current_level_id)
	return levels.get(current_index + 1)


## Returns the current level appointed in the [LevelLoader].
func get_current_level() -> Level:
	return level_loader.current_level


## Returns the current level id appointed in the [LevelLoader].
func get_current_level_id() -> LevelConfig.Level:
	return level_loader.current_level_id


## Saves (and persists) checkpoint data, saves claims, saves player and malpka.
func save_checkpoint_reach(checkpoint_data: LevelCheckpoint.Data) -> void:
	var saved := checkpoint_manager.set_data(checkpoint_data)

	if not saved:
		return

	save_claims()
	persistence_manager.save_checkpoint(checkpoint_data)
	persistence_manager.save_player(
		GameManager.lives,
		GameManager.score,
		player.malpka_module.is_active() if is_instance_valid(player) else false,
	)


## Saves claims from [ClaimManager] to persistence.
func save_claims() -> void:
	var claimed := claim_manager.get_claimed()
	persistence_manager.save_claims(claimed)


## Saves lives, score, and checks whether malpka is active.
func save_player() -> void:
	persistence_manager.save_player(
		GameManager.lives,
		GameManager.score,
		player.malpka_module.is_active() if is_instance_valid(player) else false,
	)


## Saves lives, score and sets malpka to false in persistence.
func save_death() -> void:
	persistence_manager.save_player(GameManager.lives, GameManager.score, false)


## Resets and clears all managers (for current level).
func clear_managers() -> void:
	claim_manager.clear_for_level(get_current_level_id())
	crates_manager.reset_destroyable_crate_counts()
	checkpoint_manager.clear()
	particles_manager.hide_all()
