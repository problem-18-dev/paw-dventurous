class_name PlayerFreeze
extends PlayerState


func enter(_data := { }) -> void:
	player.disable_input_and_movement()
