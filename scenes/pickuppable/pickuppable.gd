@tool
class_name Pickuppable
extends RigidBody3D

signal picked_up(type: PickuppableConfig.Type)

const ROTATE_SPEED := deg_to_rad(35)
const FLOAT_HEIGHT := 0.05
const FLOAT_DURATION := 5.0

@export var data: PickuppableResource

@onready var _model: Node3D = $Model
@onready var _animation_player: AnimationPlayer = $AnimationPlayer
@onready var _claim_component: ClaimComponent = $ClaimComponent


func _ready() -> void:
	_apply_data()
	_rotate()
	_float()


func _apply_data() -> void:
	if not data:
		return

	if not Engine.is_editor_hint():
		name = data.name

	_model.add_child(data.model.instantiate())


func _rotate() -> void:
	if Engine.is_editor_hint():
		return

	_animation_player.play(&"rotate", -1, signf(randf() - 0.5))


func _float() -> void:
	if Engine.is_editor_hint():
		return

	var tween := create_tween().set_loops().set_trans(Tween.TRANS_SINE)
	tween.tween_property(_model, "position:y", FLOAT_HEIGHT, FLOAT_DURATION / 2)
	tween.tween_property(_model, "position:y", 0, FLOAT_DURATION / 2)


func _on_pickup_3d_picked_up() -> void:
	_claim_component.claim()
	picked_up.emit(data.type)
	queue_free()


func _on_claim_component_already_claimed() -> void:
	queue_free()
