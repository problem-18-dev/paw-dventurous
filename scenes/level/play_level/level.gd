## Base level class. Maximum playable level width is 5.5m.$"."
class_name Level
extends Node3D

signal intro_finished
signal intro_skipped
signal finish_reached
signal claimed(category: ClaimConfig.Category, path: NodePath)
signal pickuppable_picked_up(type: PickuppableConfig.Type)
signal crate_destroyed
signal checkpoint_reached(checkpoint_data: LevelCheckpoint.Data)

const PLAY_AREA_WIDTH := 4.5
const PLAY_AREA_HEIGHT := 4.0

## Whether the player's forward and backward movement axis should be reversed.
@export var reverse_player_movement := false

@onready var _level_start_camera: LevelStartCamera = $LevelStartCamera
@onready var _spawn: Spawn = $Spawn
@onready var _crates: Node3D = $Crates
@onready var _checkpoints: Node3D = $Checkpoints


func _ready() -> void:
	_connect_claims()
	_connect_checkpoints()
	_level_start_camera.skipped.connect(intro_skipped.emit, CONNECT_ONE_SHOT)


## Calls every [ClaimComponent] in the [Level] and checks existing claim.
func handle_claimed(claimed_data: ClaimManager.ClaimData) -> void:
	for node: ClaimComponent in get_tree().get_nodes_in_group(GroupConfig.CLAIM):
		var claim_component := node as ClaimComponent

		for category: ClaimConfig.Category in claimed_data.claims:
			var claims: Array = claimed_data.claims[category]
			for node_path in claims:
				claim_component.check_already_claimed(node_path, category)


## Starts the level's start camera tween (from end to spawn of level).
## Emits [signal intro_finished] when done.
func start_intro_async() -> void:
	await _level_start_camera.tween_camera_async()


## Returns the level's current spawn position.
func get_spawn_position() -> Vector3:
	return _spawn.get_spawn_position()


## Returns count of all destroyable crates.
func get_destroyable_crates_count() -> int:
	var count := 0
	for child in _crates.get_children():
		if child is not Crate:
			Log.err("Attempting to count crates but child is not Crate.")
			continue

		var crate := child as Crate

		if not crate.can_be_destroyed() or crate.is_queued_for_deletion():
			continue

		count += 1

	return count


func _connect_claims() -> void:
	# Getting parent will always result in the path starting from the level's name.
	var parent: Node = get_parent()

	for claim_component: ClaimComponent in get_tree().get_nodes_in_group(GroupConfig.CLAIM):
		var node_path := parent.get_path_to(claim_component)
		claim_component.set_path(node_path)
		claim_component.claimed.connect(claimed.emit, CONNECT_ONE_SHOT)


func _connect_checkpoints() -> void:
	var parent: Node = get_parent()

	for node in _checkpoints.get_children():
		if node is not LevelCheckpoint:
			Log.err("[Base level]", "Connecting checkpoint but is not LevelCheckpoint.")
			continue

		var checkpoint := node as LevelCheckpoint
		var node_path := parent.get_path_to(checkpoint)
		checkpoint.set_path(node_path)
		checkpoint.checkpoint_reached.connect(checkpoint_reached.emit, CONNECT_ONE_SHOT)


func _on_pickuppables_child_entered_tree(node: Node) -> void:
	if node is not Pickuppable:
		Log.err("[Base Level]", "Child in Pickuppables container is not a Pickuppable.")
		return

	var pickuppable := node as Pickuppable
	pickuppable.picked_up.connect(pickuppable_picked_up.emit, CONNECT_ONE_SHOT)


func _on_crates_child_entered_tree(node: Node) -> void:
	if node is not Crate:
		Log.err("[Base Level]", "Child in Crates container is not a Crate.")
		return

	var crate := node as Crate

	if not crate.can_be_destroyed():
		return

	crate.destroyed.connect(crate_destroyed.emit)


func _on_finish_area_player_arrived() -> void:
	finish_reached.emit()


func _on_fall_area_pickuppable_fell(type: PickuppableConfig.Type) -> void:
	pickuppable_picked_up.emit(type)
