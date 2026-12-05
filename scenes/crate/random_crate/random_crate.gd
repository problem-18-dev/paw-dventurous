@tool
class_name RandomCrate
extends Crate

var _rolling := false

@onready var _pickuppable_lottery: PickuppableLottery = $PickuppableLottery
@onready var _shape: CollisionShape3D = $Shape
@onready var _mesh_bounce: MeshBounce = $MeshBounce


func can_bounce_player() -> bool:
	return not _rolling


func hit() -> void:
	_roll()


func destroy() -> void:
	_roll()


func _roll() -> void:
	if _rolling:
		return

	# Defer trigger boolean to let player bounce first.
	set_deferred("_rolling", true)
	_mesh_bounce.bounce()
	_pickuppable_lottery.roll()


func _on_pickuppable_lottery_roll_finished(result: PickuppableLotteryEntryResource) -> void:
	var spawn_position := to_global(Vector3.UP * _shape.shape.size.y / 2)
	for i in result.count:
		PickuppableUtils.drop(result.type, spawn_position)

	queue_free()
