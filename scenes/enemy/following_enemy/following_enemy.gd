class_name FollowingEnemy
extends Path3D

const SPEED_ADJUSTMENT_CHANCE := 0.5
const SPEED_ADJUSTMENT_AMOUNT := 0.25

## How fast the enemy follows the path.
@export var speed := 2.5

var _actual_speed := speed

@onready var _path_follow: PathFollow3D = $PathFollow3D
@onready var _noise_emitter: PhantomCameraNoiseEmitter3D = $PhantomCameraNoiseEmitter3D
@onready var _speed_timer: Timer = $SpeedTimer


func _ready() -> void:
	set_physics_process(false)


func _physics_process(delta: float) -> void:
	_path_follow.progress += _actual_speed * delta

	if _path_follow.progress_ratio >= 0.999:
		end()


## Starts follow from 0.
func start() -> void:
	_path_follow.progress_ratio = 0
	_speed_timer.start()
	set_physics_process(true)
	_noise_emitter.emit()


## Ends follow at 1.
func end() -> void:
	_path_follow.progress_ratio = 1
	_speed_timer.stop()
	set_physics_process(false)
	_noise_emitter.stop()


func _attempt_speed_adjustment() -> void:
	var should_adjust := randf() < SPEED_ADJUSTMENT_CHANCE

	if not should_adjust:
		return

	if _actual_speed > speed:
		_actual_speed = randf_range(speed - SPEED_ADJUSTMENT_AMOUNT, speed)
		return

	if _actual_speed < speed:
		_actual_speed = randf_range(speed, speed + SPEED_ADJUSTMENT_AMOUNT)
		return

	_actual_speed = randf_range(speed - SPEED_ADJUSTMENT_AMOUNT, speed + SPEED_ADJUSTMENT_AMOUNT)


func _on_hitbox_3d_hit(_hurtbox: Hurtbox3D) -> void:
	set_physics_process(false)


func _on_speed_timer_timeout() -> void:
	_attempt_speed_adjustment()
