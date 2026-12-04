@tool
class_name ExplosiveCrate
extends Crate

const DEFAULT_TRIGGER_DURATION := 3.0

## Duration of countdown towards explosion after trigger.
@export var trigger_duration := DEFAULT_TRIGGER_DURATION

var _triggered := false
var _time_remaining := trigger_duration

@onready var _animation_player: AnimationPlayer = $AnimationPlayer
@onready var _trigger_timer: Timer = $TriggerTimer
@onready var _time_labels: Node3D = $TimeLabels
@onready var _mesh_bounce: MeshBounce = $MeshBounce
@onready var _shape: CollisionShape3D = $Shape


func can_bounce_player() -> bool:
	return not _triggered


func hit() -> void:
	_trigger()


func destroy() -> void:
	_explode()
	queue_free()


func _trigger() -> void:
	if _triggered:
		return

	# Defer trigger boolean to let player bounce first.
	set_deferred("_triggered", true)
	_mesh_bounce.bounce()
	_trigger_timer.start()
	_update_explosion_countdown(_time_remaining)


func _explode() -> void:
	var explosion_position: Vector3 = Vector3.UP * _shape.shape.size.y / 2
	explosion_position = to_global(explosion_position)
	Explosion.create(explosion_position)


func _update_explosion_countdown(time: float) -> void:
	_animation_player.play(&"crate_animations/blink")
	for label: Label3D in _time_labels.get_children():
		label.text = str(ceili(time))


func _on_trigger_timer_timeout() -> void:
	_time_remaining -= 1
	_update_explosion_countdown(_time_remaining)

	if _time_remaining <= 0:
		destroy()


func _on_hurtbox_3d_hit_taken(_hitbox: Hitbox3D) -> void:
	destroy()
