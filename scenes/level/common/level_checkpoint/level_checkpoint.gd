class_name LevelCheckpoint
extends Node3D

## Emitted when this checkpoint has been reached.
signal checkpoint_reached(data: LevelCheckpoint.Data)

## Index used to differentiate checkpoint data for [CheckpointManager].
@export var checkpoint_index := 0
@export var camera_preset: CameraSectionConfigResource

@onready var spawn: Spawn = $Spawn


func _ready() -> void:
	spawn.camera_preset = camera_preset


func _on_door_door_opened() -> void:
	var checkpoint_data := Data.new(checkpoint_index, spawn.get_spawn_position())
	checkpoint_reached.emit(checkpoint_data)


class Data:
	var _index: int
	var _spawn_position: Vector3


	func _init(index: int, spawn_position: Vector3) -> void:
		_index = index
		_spawn_position = spawn_position


	func get_index() -> int:
		return _index


	func get_spawn_position() -> Vector3:
		return _spawn_position
