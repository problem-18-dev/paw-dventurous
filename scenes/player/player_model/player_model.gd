class_name PlayerModel
extends Node3D

const SQUASH_SCALE := Vector3(1, 0.925, 1)
const SQUASH_DURATION := 0.1
const STRETCH_SCALE := Vector3(1, 1.1, 1)
const STRETCH_DURATION := 0.2

var _tween: Tween

@onready var _animation_player: AnimationPlayer = $AnimationPlayer
@onready var _animation_tree: AnimationTree = $AnimationTree
@onready var _state_machine: AnimationNodeStateMachinePlayback = $AnimationTree.get(
	"parameters/Locomotion/playback"
)
@onready var _skeleton: Skeleton3D = %Skeleton3D


func _init() -> void:
	Juice.time_scale_changed.connect(_on_juice_time_scale_changed)


func idle() -> void:
	_state_machine.travel(&"idle")


func walk() -> void:
	_state_machine.travel(&"walk")


func jump() -> void:
	_state_machine.travel(&"jump")


func fall() -> void:
	_state_machine.travel(&"fall")


func attack() -> void:
	_animation_tree.set("parameters/Attack/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)


func die() -> void:
	_state_machine.travel(&"die")


func sit() -> void:
	_state_machine.travel(&"sit")


func stop() -> void:
	_animation_tree.active = false


func squash() -> void:
	_tween = _reset_tween()
	_tween.tween_method(_scale_skeleton, Vector3.ONE, SQUASH_SCALE, SQUASH_DURATION)
	_tween.tween_method(_scale_skeleton, SQUASH_SCALE, Vector3.ONE, SQUASH_DURATION)


func stretch() -> void:
	_tween = _reset_tween()
	_tween.tween_method(_scale_skeleton, Vector3.ONE, STRETCH_SCALE, STRETCH_DURATION)
	_tween.tween_method(_scale_skeleton, STRETCH_SCALE, Vector3.ONE, STRETCH_DURATION)


func _reset_tween() -> Tween:
	if _tween:
		_tween.kill()

	return create_tween()


func _scale_skeleton(new_scale: Vector3) -> void:
	_skeleton.set_bone_pose_scale(0, new_scale)


func _on_juice_time_scale_changed(time_scale: float) -> void:
	_animation_player.speed_scale = time_scale
