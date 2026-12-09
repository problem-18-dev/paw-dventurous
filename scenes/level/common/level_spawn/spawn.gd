@tool
class_name Spawn
extends Node3D

@export var camera_preset: CameraSectionConfigResource

@onready var camera: PhantomCamera3D = $SpawnCamera
@onready var spawn_marker: Marker3D = $SpawnMarker


func _ready() -> void:
	if not camera_preset:
		return

	camera.set_follow_offset(camera_preset.follow_offset)
	camera.rotation_degrees = camera_preset.rotation_degrees
	camera.set_priority(CameraConfig.PRIORITY_INACTIVE)


func get_spawn_position() -> Vector3:
	return spawn_marker.global_position
