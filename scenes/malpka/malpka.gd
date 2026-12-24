class_name Malpka
extends Node3D

const UID := "uid://d2h42tf3esxno"
const FOLLOW_SPEED := 4.0
const BOB_SPEED := 3.0
const FLOAT_DISTANCE := 0.04
const FLOAT_SPEED := 8.0
const FLICKER_DURATION := 0.5

var _follow_target: Node3D

@onready var _model: Node3D = $MalpkaModel
@onready var _flicker: Flicker = $Flicker


func _ready() -> void:
	_bob()


func _physics_process(delta: float) -> void:
	_follow(delta)
	_rotate()


func setup(new_target: Node3D, new_transform: Transform3D) -> void:
	_follow_target = new_target
	transform = new_transform
	_flicker.enable(FLICKER_DURATION)


func _follow(delta: float) -> void:
	global_position = global_position.lerp(
		_follow_target.global_position,
		1.0 - exp(-FOLLOW_SPEED * delta),
	)


func _rotate() -> void:
	basis = _follow_target.global_basis


func _bob() -> void:
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE).set_loops()
	tween.tween_property(_model, "position:y", 0.01, BOB_SPEED / 2)
	tween.tween_property(_model, "position:y", -0.01, BOB_SPEED / 2)

	var float_tween := create_tween()
	float_tween.set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE).set_loops()
	float_tween.tween_property(_model, "position:x", FLOAT_DISTANCE, FLOAT_SPEED / 2)
	float_tween.tween_property(_model, "position:x", -FLOAT_DISTANCE, FLOAT_SPEED / 2)
