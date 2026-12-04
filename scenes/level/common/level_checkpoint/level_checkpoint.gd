class_name LevelCheckpoint
extends Node3D

## Emitted when this checkpoint has been reached.
signal checkpoint_reached(data: LevelCheckpoint.Data)

@export var checkpoint_index := 0

@onready var spawn_marker: Marker3D = $SpawnMarker


func _on_door_door_opened() -> void:
	var checkpoint_data := Data.new(checkpoint_index, spawn_marker.global_position)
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
