class_name LevelFallArea
extends Area3D


func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		body.fall()
		return

	body.queue_free()
