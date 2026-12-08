## Base level class. Maximum playable level width is 5.5m.
class_name Level
extends Node3D

signal pickuppable_picked_up(type: PickuppableConfig.Type)
signal crate_destroyed
signal random_crate_rolled(crate_id: StringName)
signal checkpoint_reached(checkpoint_data: LevelCheckpoint.Data)
signal intro_finished

const PLAY_AREA_WIDTH := 5.5
const PLAY_AREA_HEIGHT := 4.0

@onready var _initial_spawn_marker: Marker3D = $InitialSpawnMarker
@onready var _level_start_camera: LevelStartCamera = $LevelStartCamera
@onready var _crates: Node3D = $Crates


## Replaces all random crates which id is in the given array [param rolled_random_crates]
## with a normal [DropCrate].[br][br]
## [b]Make sure to do this after the level's been instantiated.[/b]
func replace_random_crates(rolled_random_crates: Array[StringName]) -> void:
	for crate: RandomCrate in _crates.find_children("*", "RandomCrate"):
		if not rolled_random_crates.has(crate.crate_id):
			continue

		crate.replace_with_drop_crate()


## Starts the level's start camera tween (from end to spawn of level).
## Emits [signal intro_finished] when done.
func start_intro() -> void:
	if not _level_start_camera.is_valid():
		Log.info("Level start camera is invalid, skipping intro.")
	else:
		_level_start_camera.tween_camera()
		await _level_start_camera.finished

	intro_finished.emit()


## Returns the level's initial spawn position.
func get_initial_spawn_position() -> Vector3:
	return _initial_spawn_marker.global_position


func _on_pickuppables_child_entered_tree(pickuppable: Pickuppable) -> void:
	if pickuppable is not Pickuppable:
		Log.err("[Base Level]", "Child in Pickuppables container is not a Pickuppable.")
		return

	pickuppable.picked_up.connect(pickuppable_picked_up.emit, CONNECT_ONE_SHOT)


func _on_checkpoints_child_entered_tree(checkpoint: LevelCheckpoint) -> void:
	if checkpoint is not LevelCheckpoint:
		Log.err("[Base Level]", "Child in Checkpoints container is not a LevelCheckpoint.")
		return

	checkpoint.checkpoint_reached.connect(checkpoint_reached.emit, CONNECT_ONE_SHOT)


func _on_crates_child_entered_tree(crate: Crate) -> void:
	crate.destroyed.connect(crate_destroyed.emit)

	if crate is RandomCrate:
		crate.rolled.connect(random_crate_rolled.emit, CONNECT_ONE_SHOT)
