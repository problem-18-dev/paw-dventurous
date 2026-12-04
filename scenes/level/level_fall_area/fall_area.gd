class_name LevelFallArea
extends Area3D


func _on_body_entered(player: Player) -> void:
	player.fall()
