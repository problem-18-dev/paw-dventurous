class_name CameraSectionOffsetHandler
extends Node

## Which camera section's camera offset to handle.
@export var camera_section: CameraSection
@export_group("Input")
## How long a direction must be held for the offset to lerp.
@export var hold_time := 0.25
## Dot product threshold for direction.
@export var input_threshold := 0.6
@export_group("Offset")
## How fast to lerp offset.
@export var offset_speed := 1.5

var _base_offset := Vector3.ZERO
var _hold_time_elapsed := 0.0
var _target_offset: Vector3


func _physics_process(delta: float) -> void:
	_handle_input(delta)

	var lerp_weight := 1 - exp(-offset_speed * delta)
	camera_section.camera.follow_offset = camera_section.camera.follow_offset.lerp(
		_target_offset,
		lerp_weight,
	)


## Resets the offset to base offset.
func reset() -> void:
	_hold_time_elapsed = 0
	_target_offset = _base_offset
	camera_section.camera.follow_offset = _target_offset


## Sets base offset of the camera, defaults to [code]Vector3.ZERO[/code].
func set_base_offset(base_offset: Vector3) -> void:
	_base_offset = base_offset
	_target_offset = base_offset


func _handle_input(delta: float) -> void:
	var input := Input.get_vector(&"move_left", &"move_right", &"move_forward", &"move_backward")

	if input.is_zero_approx():
		_hold_time_elapsed = 0
		return

	_hold_time_elapsed += delta
	if _hold_time_elapsed >= hold_time:
		_set_target_offset(input)
		_hold_time_elapsed = 0


func _set_target_offset(input: Vector2) -> void:
	if Vector2.UP.dot(input) > input_threshold:
		_target_offset = _base_offset + camera_section.config_resource.forward_offset
	elif Vector2.DOWN.dot(input) > input_threshold:
		_target_offset = _base_offset + camera_section.config_resource.backward_offset
