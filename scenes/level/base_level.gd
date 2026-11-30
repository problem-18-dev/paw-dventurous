## Base level class. Maximum playable level width is 5.5m.
class_name BaseLevel
extends Node3D

signal pickuppable_picked_up(type: GameConfig.PickuppableType)
signal checkpoint_reached(spawn_position: Vector3)

const PLAY_AREA_WIDTH := 5.5
const PLAY_AREA_HEIGHT := 4.0

var _spawn_position: Vector3

@onready var _initial_spawn_marker: Marker3D = $InitialSpawnMarker
@onready var _pickuppables: Node3D = $Pickuppables
@onready var _checkpoints: Node3D = $Checkpoints


func _ready() -> void:
	_spawn_position = _initial_spawn_marker.global_position

	_connect_pickuppables()
	_connect_checkpoints()


## Returns current spawn position (checkpoints included).
## Should always be the initial spawn on load.
func get_spawn_position() -> Vector3:
	return _spawn_position


func _connect_checkpoints() -> void:
	for child: LevelCheckpoint in _checkpoints.get_children():
		if child is not LevelCheckpoint:
			Log.err("[Base Level]", "Child in Checkpoints container is not a LevelCheckpoint.")
			continue

		child.checkpoint_reached.connect(_on_checkpoint_reached, CONNECT_ONE_SHOT)


func _connect_pickuppables() -> void:
	for child: Pickuppable in _pickuppables.get_children():
		if child is not Pickuppable:
			Log.err("[Base Level]", "Child in Pickuppables container is not a Pickuppable.")
			continue

		child.picked_up.connect(pickuppable_picked_up.emit, CONNECT_ONE_SHOT)


func _on_checkpoint_reached(spawn_position: Vector3) -> void:
	_spawn_position = spawn_position
	checkpoint_reached.emit(spawn_position)
