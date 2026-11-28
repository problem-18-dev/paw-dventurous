## Base level class. Maximum playable level width is 7m.
class_name BaseLevel
extends Node3D

const PLAY_AREA_WIDTH := 5.5
const PLAY_AREA_HEIGHT := 4.0

@onready var _spawn_marker: Marker3D = $SpawnMarker


## Returns spawn marker position.
func get_player_spawn_position() -> Vector3:
	return _spawn_marker.global_position
