@tool
class_name VerticalMovingPlatform
extends Node3D

## Delay before the platform starts tweening. Useful for when there's multiple platforms.
@export var start_delay := 0.0
## How long the platform will stay up.
@export var stay_up_duration := 3.0
## How long the platform will stay down.
@export var stay_down_duration := 2.0
@export_group("Tween")
@export_subgroup("Tween up")
@export var tween_up_duration := 0.25
@export var tween_up_ease := Tween.EaseType.EASE_OUT
@export var tween_up_trans := Tween.TransitionType.TRANS_CIRC
@export_subgroup("Tween down")
@export var tween_down_duration := 1.0
@export var tween_down_ease := Tween.EaseType.EASE_IN
@export var tween_down_trans := Tween.TransitionType.TRANS_BACK
@export_group("")
@export_tool_button("Test") var tween_action: Callable = start
@export_tool_button("Stop") var stop_action: Callable = stop

var _tween: Tween

@onready var _platform: AnimatableBody3D = $VerticalMovingPlatform
@onready var _shape: CollisionShape3D = $VerticalMovingPlatform/Shape


func _ready() -> void:
	_platform.position = Vector3.ZERO

	if Engine.is_editor_hint():
		return

	start()


## Starts tweening after given [member start_delay].
func start() -> void:
	await get_tree().create_timer(start_delay, false).timeout

	var movement_height: float = _shape.shape.height

	_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).set_loops()

	_tween.set_ease(tween_down_ease).set_trans(tween_down_trans)
	_tween.tween_property(_platform, "position:y", -movement_height, tween_down_duration) \
			.set_delay(stay_up_duration)

	_tween.set_ease(tween_up_ease).set_trans(tween_up_trans)
	_tween.tween_property(_platform, "position:y", 0, tween_up_duration) \
			.set_delay(stay_down_duration)


## Stops the tween.
func stop() -> void:
	if _tween:
		_tween.kill()
