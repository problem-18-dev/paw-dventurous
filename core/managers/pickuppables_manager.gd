class_name PickuppablesManager
extends Node


func handle_pick_up(type: GameConfig.PickuppableType) -> void:
	match type:
		GameConfig.PickuppableType.LIFE:
			GameManager.add_life()
		GameConfig.PickuppableType.DOG_TREAT:
			GameManager.add_point()
