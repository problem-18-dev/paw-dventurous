class_name FallingObstacle
extends Node3D

@export var knife_scene: PackedScene
@export_range(0.1, 2.5) var min_drop_interval := 1.0
@export_range(0.1, 2.5) var max_drop_interval := 2.5

var _previous_drop: Marker3D

@onready var _spawn_timer: Timer = $SpawnTimer
@onready var _spawn_markers: Array[Marker3D] = [
	$SpawnMarkers/Left,
	$SpawnMarkers/MiddleLeft,
	$SpawnMarkers/MiddleRight,
	$SpawnMarkers/Right,
]


func _init() -> void:
	add_to_group(GroupConfig.FALLING_OBSTACLE)


func _ready() -> void:
	_drop()


func stop() -> void:
	_spawn_timer.stop()


func _drop() -> void:
	var eligible_drops := _get_drop_without_previous()
	var chosen_drop: Marker3D = eligible_drops.pick_random()
	_previous_drop = chosen_drop

	var knife: Knife = load(Knife.UID).instantiate()
	await GameUtils.spawn_in_entities(knife, chosen_drop.global_position)
	knife.activate()

	var next_time := randf_range(min_drop_interval, max_drop_interval)
	_spawn_timer.start(next_time)


func _get_drop_without_previous() -> Array[Marker3D]:
	if not _previous_drop:
		return _spawn_markers

	return _spawn_markers.filter(
		func(m: Marker3D) -> bool:
			return m != _previous_drop,
	)


func _on_spawn_timer_timeout() -> void:
	_drop()
