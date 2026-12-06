@tool
class_name RandomCrate
extends Crate

## Emitted when the crate has dropped a [Pickuppable].
signal dropped(type: PickuppableConfig.Type)
signal rolled(id: StringName)

const DROP_CRATE_UID := "uid://ccgiun6yxoea3"
const DROP_CRATE_NORMAL_DATA := "uid://b0q6tl2du8n5h"

@export var crate_id := &"1"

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


## Replaces this crate with a normal [DropCrate].
func replace_with_drop_crate() -> void:
	var drop_crate: DropCrate = load(DROP_CRATE_UID).instantiate()
	drop_crate.drop_crate_data = load(DROP_CRATE_NORMAL_DATA)

	var crates_container: Node3D = get_tree().get_first_node_in_group(&"crates")
	crates_container.add_child.call_deferred(drop_crate)
	drop_crate.global_transform = global_transform
	queue_free()


func _roll() -> void:
	if _rolling:
		return

	# Defer trigger boolean to let player bounce first.
	set_deferred("_rolling", true)
	_mesh_bounce.bounce()
	_pickuppable_lottery.roll()
	rolled.emit(crate_id)


func _on_pickuppable_lottery_roll_finished(result: PickuppableLotteryEntryResource) -> void:
	var spawn_position := to_global(Vector3.UP * _shape.shape.size.y / 2)
	for i in result.count:
		PickuppableUtils.drop(result.type, spawn_position)
		dropped.emit(result.type)

	queue_free()
