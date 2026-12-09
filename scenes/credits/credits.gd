class_name Credits
extends Node3D

const MAIN_MENU_UID := "uid://d0b07hmqa1wmt"


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"jump"):
		get_tree().change_scene_to_file(MAIN_MENU_UID)
