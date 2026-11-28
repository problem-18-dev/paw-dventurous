class_name FallingObstacle
extends Node3D

const KNIFE_UID := "uid://dth2hlscuslpi"

@export var min_drop_interval := 1.0
@export var max_drop_interval := 3.0

var _previous_drop: Marker3D

@onready var knives: Node3D = $Knives
@onready var spawn_markers: Array[Marker3D] = [
	$Knives/Left,
	$Knives/MiddleLeft,
	$Knives/MiddleRight,
	$Knives/Right,
]


func _ready() -> void:
	_drop()


func _drop() -> void:
	var eligible_drops := _get_drop_without_previous()
	var chosen_drop: Marker3D = eligible_drops.pick_random()
	_previous_drop = chosen_drop

	var knife: Knife = load(KNIFE_UID).instantiate()
	knives.add_child(knife)
	knife.global_position = chosen_drop.global_position
	knife.activate()

	var _next_time := randf_range(min_drop_interval, max_drop_interval)
	await get_tree().create_timer(_next_time, false, true).timeout
	_drop()


func _get_drop_without_previous() -> Array[Marker3D]:
	if not _previous_drop:
		return spawn_markers

	return spawn_markers.filter(
		func(m: Marker3D) -> bool:
			return m != _previous_drop,
	)
