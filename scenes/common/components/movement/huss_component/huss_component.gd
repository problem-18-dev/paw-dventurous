@tool
class_name HussComponent
extends Node

const HUSS_FORCE := 15.0
const HUSS_RANDOMIZER := 0.5
const HUSS_HEIGHT_MIN := 1.0
const HUSS_HEIGHT_MAX := 2.0
const HUSS_ROTATION := TAU * 2
const HUSS_TIME := 1.0

## Which node the velocity will be applied to.
@export var target: PhysicsBody3D:
	set(value):
		target = value
		update_configuration_warnings()
## Which node to tween the huss with.
@export var tween_target: Node3D:
	set(value):
		tween_target = value
		update_configuration_warnings()

var _rotation_direction := 1.0


func _ready() -> void:
	var parent := get_parent()
	if not target and parent is PhysicsBody3D:
		target = parent

	set_process(false)
	_initialize_rotation()


func _process(delta: float) -> void:
	tween_target.rotate_y(HUSS_ROTATION * _rotation_direction * delta)


func _get_configuration_warnings() -> PackedStringArray:
	var errors: PackedStringArray = []
	if not target:
		errors.append("Target must be PhysicsBody3D.")
	if not tween_target:
		errors.append("No tween target, will not rotate.")
	return errors


## Applies velocity to [member target] from position. Tweens scale to 0 and frees target.
func huss(from: Vector3) -> void:
	var direction := from.direction_to(target.global_position)
	direction.y = 0

	set_process(true)
	_handle_velocity_change(direction)
	_tween_scale_and_free()


func _initialize_rotation() -> void:
	_rotation_direction = signf(randf() - 0.5)


func _handle_velocity_change(direction: Vector3) -> void:
	var random := Vector3(
		randf_range(-HUSS_RANDOMIZER, HUSS_RANDOMIZER),
		randf_range(HUSS_HEIGHT_MIN, HUSS_HEIGHT_MAX),
		randf_range(-HUSS_RANDOMIZER, HUSS_RANDOMIZER),
	)

	var property := &"velocity" if target is CharacterBody3D else &"linear_velocity"
	var velocity_direction := Vector3(
		(direction.x + random.x) * HUSS_FORCE,
		random.y,
		(direction.z + random.z) * HUSS_FORCE,
	)
	target.set_deferred(property, velocity_direction)


func _tween_scale_and_free() -> void:
	if tween_target:
		var tween := create_tween()
		tween.tween_property(tween_target, "scale", Vector3.ONE * 0.5, HUSS_TIME)
		await tween.finished

	target.queue_free()
