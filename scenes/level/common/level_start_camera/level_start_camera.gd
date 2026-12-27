@tool
class_name LevelStartCamera
extends Node3D

## Emitted when the camera has finished tweening.
signal finished
## Emitted when the intro has been skipped.
signal skipped

const SPEED := 10.0
const SKIP_SPEED_SCALE := 3.75

@export var camera_config: CameraSectionConfigResource
@export_group("Tween")
@export var ease_type := Tween.EaseType.EASE_IN_OUT
@export var trans_type := Tween.TransitionType.TRANS_EXPO

var _tween: Tween
var _skipped := false

@onready var path: Path3D = $Path3D
@onready var path_follow: PathFollow3D = $Path3D/PathFollow3D
@onready var camera: PhantomCamera3D = $Path3D/PathFollow3D/PhantomCamera3D


func _ready() -> void:
	if not camera_config:
		return

	_setup_path_follow()
	_setup_camera()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"jump"):
		_skip()


func _get_configuration_warnings() -> PackedStringArray:
	if not camera_config:
		return ["No camera preset assigned."]
	return []


## Returns [code]true[/code] if path exists with more than 1 point.
func is_valid() -> bool:
	return camera_config and is_instance_valid(path.curve) and path.curve.point_count > 1


## Tweens the camera from 1.0 to 0.0 of [member path]. Emits [signal finished] when done.
## Returns [code]true[/code] if the tween is valid to begin with.
func tween_camera_async() -> void:
	camera.priority = CameraConfig.PRIORITY_INTRO

	_tween = create_tween()
	_tween.set_ease(ease_type).set_trans(trans_type)
	var speed := path.curve.get_baked_length() / SPEED
	_tween.tween_property(path_follow, "progress_ratio", 0.0, speed).from(1.0)
	await _tween.finished

	camera.priority = CameraConfig.PRIORITY_INACTIVE
	finished.emit()


## Skips the intro tween by speeding up with [member SKIP_SPEED_SCALE] if valid.
func _skip() -> void:
	if _skipped:
		return

	if _tween and _tween.is_running():
		_skipped = true
		_tween.set_speed_scale(SKIP_SPEED_SCALE)
		skipped.emit()


func _setup_path_follow() -> void:
	path_follow.rotation_mode = PathFollow3D.ROTATION_ORIENTED
	path_follow.loop = false


func _setup_camera() -> void:
	if not is_valid():
		camera.priority = CameraConfig.PRIORITY_READY
		return

	camera.rotation_degrees = camera_config.rotation_degrees
