class_name LevelCheckpoint
extends Node3D

## Emitted when this checkpoint has been reached.
signal checkpoint_reached(data: LevelCheckpoint.Data)

## Index used to differentiate checkpoint data for [CheckpointManager].
@export var camera_preset: CameraSectionConfigResource

var _path: NodePath

@onready var spawn: Spawn = $Spawn


func _ready() -> void:
	spawn.camera_preset = camera_preset


func set_path(new_path: NodePath) -> void:
	_path = new_path


func _on_door_door_opened() -> void:
	var checkpoint_data := Data.new(_path, spawn.get_spawn_position())
	checkpoint_reached.emit(checkpoint_data)


class Data:
	var _path: NodePath
	var _spawn_position: Vector3


	func _init(path: NodePath, spawn_position: Vector3) -> void:
		_path = path
		_spawn_position = spawn_position


	## Returns [code]true[/code] if path is not empty, and spawn position is valid.
	func is_valid() -> bool:
		return not _path.is_empty() and _spawn_position != null


	func get_path() -> NodePath:
		return _path


	func get_spawn_position() -> Vector3:
		return _spawn_position
