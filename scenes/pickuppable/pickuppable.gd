@tool
class_name Pickuppable
extends RigidBody3D

signal picked_up(type: PickuppableConfig.Type)

const ROTATE_SPEED := deg_to_rad(35)
const FLOAT_HEIGHT := 0.05
const FLOAT_DURATION := 5.0

const LAUNCH_SPEED := 1.0
const LAUNCH_UP_SPEED := 2.0
const LAUNCH_DEFAULT_DIRECTION := Vector3.FORWARD
const LAUNCH_DEFAULT_ANGLE := TAU

@export var data: PickuppableResource

## If true, [Pickuppable] will launch at spawn.
var launch_on_ready := false

@onready var _model: Node3D = $Model
@onready var _pickup: Pickup3D = $Pickup3D


## Static factory, returns a [Pickuppable].
## [param type] defines what to spawn, [param at] defines the global position,
## [param launch] defines whether to give it quick invincibility
## and a launch (like from a crate).
static func create(type: PickuppableConfig.Type, at: Vector3, launch := false) -> Pickuppable:
	var instance: Pickuppable = load(PickuppableConfig.SCENE_UID).instantiate()
	instance.data = PickuppableConfig.get_pickuppable_data(type)
	instance.launch_on_ready = launch

	var tree: SceneTree = Engine.get_main_loop()
	var container: Node3D = tree.get_first_node_in_group(&"pickuppables")

	instance.position = container.to_local(at)
	container.add_child.call_deferred(instance)
	return instance


func _ready() -> void:
	_apply_data()
	_float()
	_launch()


func _process(delta: float) -> void:
	_model.rotate_y(ROTATE_SPEED * delta)


func _apply_data() -> void:
	if not data:
		return

	if not Engine.is_editor_hint():
		name = data.name

	_model.add_child(data.model.instantiate())


func _float() -> void:
	if Engine.is_editor_hint():
		set_process(false)
		return

	var tween := create_tween().set_loops().set_trans(Tween.TRANS_SINE)
	tween.tween_property(_model, "position:y", FLOAT_HEIGHT, FLOAT_DURATION / 2)
	tween.tween_property(_model, "position:y", 0, FLOAT_DURATION / 2)


func _launch() -> void:
	if Engine.is_editor_hint():
		return

	if not launch_on_ready:
		_pickup.enable()
		return

	var direction := LAUNCH_DEFAULT_DIRECTION.rotated(Vector3.UP, LAUNCH_DEFAULT_ANGLE * randf())
	linear_velocity = direction * LAUNCH_SPEED + Vector3.UP * LAUNCH_UP_SPEED


func _on_pickup_3d_picked_up() -> void:
	picked_up.emit(data.type)
	queue_free()


func _on_sleeping_state_changed() -> void:
	if sleeping:
		_pickup.enable()
