class_name Knife
extends RigidBody3D

const UID := "uid://dth2hlscuslpi"
## 90 degrees around Y-axis per second.
const SPIN_VEL := Vector3.UP * deg_to_rad(90)

@export var fade_duration := 0.75
@export var active_on_ready := false

@onready var knife_model: Node3D = $KnifeModel
@onready var shape: CollisionShape3D = $Shape
@onready var hitbox: Hitbox3D = $Hitbox3D
@onready var blob_shadow: BlobShadowCompat = $BlobShadowCompat3D


func _ready() -> void:
	if not active_on_ready:
		return

	activate()


## Unfreezes and sets spinning velocity.
func activate() -> void:
	freeze = false
	angular_velocity = SPIN_VEL * signf(randf() - 0.5)


## Freezes and unsets spinning velocity.
func deactivate() -> void:
	freeze = true
	angular_velocity = Vector3.ZERO


func _disable() -> void:
	blob_shadow.hide()
	hitbox.disable()


func _fade_out() -> void:
	var tween := create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(knife_model, "scale", Vector3.ZERO, fade_duration)
	tween.tween_callback(queue_free)


func _on_body_entered(_body: Node) -> void:
	_disable()


func _on_sleeping_state_changed() -> void:
	if not sleeping:
		return

	_disable()
	_fade_out()


func _on_timeout_timer_timeout() -> void:
	_disable()
	_fade_out()
