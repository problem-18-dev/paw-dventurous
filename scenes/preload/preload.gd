class_name Preload
extends Node3D

const UID := "uid://dy3iu6vei5pf2"

@onready var _spawn_marker: Marker3D = $SpawnMarker
@onready var _phantom_camera_3d: PhantomCamera3D = $PhantomCamera3D


func _ready() -> void:
	_phantom_camera_3d.set_priority(CameraConfig.PRIORITY_PRELOAD)


func get_warm_up_position() -> Vector3:
	return _spawn_marker.global_position
