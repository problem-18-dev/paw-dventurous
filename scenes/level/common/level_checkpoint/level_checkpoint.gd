class_name LevelCheckpoint
extends Node3D

## Emitted when this checkpoint has been reached.
signal checkpoint_reached(spawn_position: Vector3)

@onready var spawn_marker: Marker3D = $SpawnMarker


func _on_door_door_opened() -> void:
	checkpoint_reached.emit(spawn_marker.global_position)
