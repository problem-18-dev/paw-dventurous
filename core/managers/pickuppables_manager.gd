class_name PickuppablesManager
extends Node


func handle_pick_up(type: PickuppableConfig.Type) -> void:
	match type:
		PickuppableConfig.Type.LIFE:
			GameManager.add_life()
		PickuppableConfig.Type.DOG_TREAT:
			GameManager.add_points()
