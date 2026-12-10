@tool
class_name SpecialPickuppable
extends Pickuppable

@onready var _claim_component: ClaimComponent = $ClaimComponent


func _on_claim_component_already_claimed() -> void:
	queue_free()


func _on_pickup_3d_picked_up() -> void:
	super()
	_claim_component.claim()
