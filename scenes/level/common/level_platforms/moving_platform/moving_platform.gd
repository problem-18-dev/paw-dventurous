@tool
class_name VerticalMovingPlatform
extends Node3D

## Whether the platform should stay down or move from the start.
@export var auto_start := true
## Delay before the platform starts tweening. Useful for when there's multiple platforms.
@export var start_delay := 0.0
## How long the platform will stay up.
@export var stay_up_duration := 3.0
## How long the platform will stay down.
@export var stay_down_duration := 2.0
## How long the warning will last before going down.
@export_range(0, 1.0) var go_down_warning_duration := 1.0
## How many times the tween will loop. [code]0[/code] means infinitely.
@export var move_loops := 0
@export_group("Tween")
@export_subgroup("Tween up")
@export var tween_up_duration := 0.25
@export var tween_up_ease := Tween.EaseType.EASE_OUT
@export var tween_up_trans := Tween.TransitionType.TRANS_CIRC
@export_subgroup("Tween down")
@export var tween_down_duration := 1.0
@export var tween_down_ease := Tween.EaseType.EASE_OUT
@export var tween_down_trans := Tween.TransitionType.TRANS_EXPO
@export_group("")
@export_tool_button("Test") var tween_action: Callable = start
@export_tool_button("Stop") var stop_action: Callable = func() -> void:
	stop(true)

var _tween: Tween
var _warn_tween: Tween

@onready var _animation_player: AnimationPlayer = $AnimationPlayer
@onready var _platform: StaticBody3D = $VerticalMovingPlatform
@onready var _shape: CollisionShape3D = $VerticalMovingPlatform/Shape
@onready var _movement_height: float = _shape.shape.height


func _init() -> void:
	if Engine.is_editor_hint():
		return

	Juice.time_scale_changed.connect(_on_juice_time_scale_changed)


func _ready() -> void:
	stop(true)

	if Engine.is_editor_hint():
		return

	if not auto_start:
		stay_down()
		return

	start()


## Starts tweening after given [member start_delay].
func start() -> void:
	stop()

	await get_tree().create_timer(start_delay, false, false, false).timeout

	_tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).set_loops(move_loops)

	_tween.set_ease(tween_up_ease).set_trans(tween_up_trans)
	_tween.tween_property(_platform, "position:y", 0, tween_up_duration)
	_tween.tween_interval(maxf(stay_up_duration - go_down_warning_duration, 0))

	if go_down_warning_duration > 0:
		_tween.tween_callback(_animation_player.play.bind(&"warn"))
		_tween.tween_interval(go_down_warning_duration)
		_tween.tween_callback(_animation_player.play.bind(&"RESET"))

	_tween.set_ease(tween_down_ease).set_trans(tween_down_trans)
	_tween.tween_property(_platform, "position:y", -_movement_height, tween_down_duration)
	_tween.tween_interval(stay_down_duration)


func stay_down() -> void:
	stop()
	_platform.position.y = -_movement_height


## Stops the tween. Resets position if [param reset] is set to [code]true[/code].
func stop(reset := false) -> void:
	if _tween:
		_tween.kill()

	if _warn_tween:
		_warn_tween.kill()

	if reset:
		_platform.position = Vector3.ZERO
		reset_physics_interpolation()


func _on_juice_time_scale_changed(time_scale: float) -> void:
	_animation_player.speed_scale = time_scale
