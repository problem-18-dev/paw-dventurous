@tool
class_name HussPickuppable
extends Pickuppable

const LAUNCH_SPEED := 1.0
const LAUNCH_UP_SPEED := 1.5
const LAUNCH_ENABLE_WAIT_TIME := 0.45
const LAUNCH_DEFAULT_DIRECTION := Vector3.FORWARD
const LAUNCH_DEFAULT_ANGLE := TAU

const HUSS_SPEED := 10.0
const HUSS_TIME := 1.0

## If true, [Pickuppable] will launch at spawn.
var launch_on_ready := false

@onready var _shape: CollisionShape3D = $Shape
@onready var _pickup: Pickup3D = $Pickup3D
@onready var _hurtbox: Hurtbox3D = $Hurtbox3D
@onready var _huss: HussComponent = $HussComponent


func _ready() -> void:
	super()
	_launch()


func _launch() -> void:
	if Engine.is_editor_hint():
		return

	if not launch_on_ready:
		_enable()
		return

	var direction := LAUNCH_DEFAULT_DIRECTION.rotated(Vector3.UP, LAUNCH_DEFAULT_ANGLE * randf())
	linear_velocity = direction * LAUNCH_SPEED + Vector3.UP * LAUNCH_UP_SPEED

	# Sleeping can sometimes take too long.
	await get_tree().create_timer(LAUNCH_ENABLE_WAIT_TIME, false, true).timeout
	_enable()


func _enable() -> void:
	_pickup.enable()
	_hurtbox.is_invincible = false


func _on_sleeping_state_changed() -> void:
	if not sleeping:
		return

	_enable()


func _on_hurtbox_3d_hit_taken(hitbox: Hitbox3D) -> void:
	_shape.set_deferred("disabled", true)
	_pickup.disable()
	_hurtbox.is_invincible = true
	gravity_scale = 0

	_huss.huss(hitbox.global_position)
