class_name PlayerFreeze
extends PlayerState


func enter(_data := { }) -> void:
	player.model.stop()
	player.hurtbox.is_invincible = true
	player.hitbox.disable()
	player.attack_module.disable()
	player.flicker.disable()
