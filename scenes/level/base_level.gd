## Base level class. Maximum playable level width is 5.5m.
class_name BaseLevel
extends Node3D

signal pickuppable_picked_up(type: PickuppableConfig.Type)
signal checkpoint_reached(checkpoint_data: LevelCheckpoint.Data)

const PLAY_AREA_WIDTH := 5.5
const PLAY_AREA_HEIGHT := 4.0

@onready var _initial_spawn_marker: Marker3D = $InitialSpawnMarker
@onready var _checkpoints: Node3D = $Checkpoints
@onready var _pickuppables: Node3D = $Pickuppables
@onready var _phantom_camera_host: PhantomCameraHost = $Camera3D/PhantomCameraHost


func _ready() -> void:
	_connect_checkpoints()
	_connect_pickuppables()


## Returns the level's initial spawn position.
func get_initial_spawn_position() -> Vector3:
	return _initial_spawn_marker.global_position


func _connect_checkpoints() -> void:
	for checkpoint: LevelCheckpoint in _checkpoints.get_children():
		if checkpoint is not LevelCheckpoint:
			Log.err("[Base Level]", "Child in Checkpoints container is not a LevelCheckpoint.")
			continue

		checkpoint.checkpoint_reached.connect(checkpoint_reached.emit, CONNECT_ONE_SHOT)


func _connect_pickuppables() -> void:
	for pickuppable: Pickuppable in _pickuppables.get_children():
		if pickuppable is not Pickuppable:
			Log.err("[Base Level]", "Child in Pickuppables container is not a Pickuppable.")
			continue

		pickuppable.picked_up.connect(pickuppable_picked_up.emit, CONNECT_ONE_SHOT)
