@tool
class_name NormalCrate
extends Bounceable

const PICKUPPABLE_UID := "uid://w3m1dk4pk1lm"

@onready var drop_marker: Marker3D = $DropMarker


func hit() -> void:
	destroy()


func destroy() -> void:
	_drop()
	queue_free()


func _drop() -> void:
	var pickuppable: Pickuppable = load(PICKUPPABLE_UID).instantiate()
	pickuppable.data = GameConfig.get_pickuppable_data(GameConfig.PickuppableType.DOG_TREAT)

	var pickuppables_container := get_tree().get_first_node_in_group(&"pickuppables")
	pickuppables_container.add_child(pickuppable)
	pickuppable.global_position = drop_marker.global_position


func _on_hurtbox_3d_hit_taken(_hitbox: Hitbox3D) -> void:
	destroy()
