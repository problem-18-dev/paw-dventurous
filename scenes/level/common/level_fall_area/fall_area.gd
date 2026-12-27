class_name LevelFallArea
extends Area3D

signal pickuppable_fell(type: PickuppableConfig.Type)


func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		body.fall()
		return

	if body is Pickuppable:
		pickuppable_fell.emit(body.data.type)

	body.queue_free()
