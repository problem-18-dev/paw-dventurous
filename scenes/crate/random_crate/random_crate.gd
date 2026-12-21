@tool
class_name RandomCrate
extends Crate

## Emitted when the crate has dropped a [Pickuppable].
signal dropped(type: PickuppableConfig.Type)
signal rolled(id: StringName)

const DROP_CRATE_UID := "uid://ccgiun6yxoea3"
const DROP_CRATE_NORMAL_DATA := "uid://b0q6tl2du8n5h"

var _rolling := false

@onready var _pickuppable_lottery: PickuppableLottery = $PickuppableLottery
@onready var _shape: CollisionShape3D = $Shape
@onready var _mesh_bounce: MeshBounce = $MeshBounce
@onready var _claim_component: ClaimComponent = $ClaimComponent


func can_bounce_player() -> bool:
	return not _rolling


func hit() -> void:
	_roll()


func attack() -> void:
	_roll()


func _roll() -> void:
	_mesh_bounce.bounce()

	if _rolling:
		return

	_rolling = true
	_pickuppable_lottery.roll()
	_claim_component.claim()


func _on_pickuppable_lottery_roll_finished(result: PickuppableLotteryEntryResource) -> void:
	var spawn_position := to_global(Vector3.UP * _shape.shape.size.y / 2)
	for i in result.count:
		PickuppableUtils.drop(result.type, spawn_position)
		dropped.emit(result.type)

	_destroy()


func _on_claim_component_already_claimed() -> void:
	var drop_crate: DropCrate = load(DROP_CRATE_UID).instantiate()
	drop_crate.drop_crate_data = load(DROP_CRATE_NORMAL_DATA)

	var crates_container: Node3D = get_tree().get_first_node_in_group(&"crates")
	crates_container.add_child(drop_crate)
	drop_crate.global_transform = global_transform
	queue_free()
