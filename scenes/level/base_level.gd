## Base level class. Maximum playable level width is 5.5m.
class_name BaseLevel
extends Node3D

const PLAY_AREA_WIDTH := 5.5
const PLAY_AREA_HEIGHT := 4.0

@onready var _spawn_marker: Marker3D = $SpawnMarker
@onready var _pickuppables: Node3D = $Pickuppables


## Returns spawn marker position.
func get_player_spawn_position() -> Vector3:
	return _spawn_marker.global_position


func get_pickuppables() -> Array[Pickuppable]:
	var pickuppables: Array[Pickuppable] = []
	for child: Pickuppable in _pickuppables.get_children():
		if child is not Pickuppable:
			Log.err("[Base Level]", "Child in Pickuppables container is not a Pickuppable.")
			continue

		pickuppables.append(child)

	return pickuppables
