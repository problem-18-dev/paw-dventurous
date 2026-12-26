@tool
class_name PickuppablesManager
extends Node

@export var game: Game


func _get_configuration_warnings() -> PackedStringArray:
	if not game:
		return ["No Game assigned."]
	return []


func handle_pick_up(type: PickuppableConfig.Type) -> void:
	match type:
		PickuppableConfig.Type.LIFE:
			GameManager.add_life()
		PickuppableConfig.Type.DOG_TREAT:
			GameManager.add_score()
		PickuppableConfig.Type.MALPKA:
			_handle_malpka_pickup()


func _handle_malpka_pickup() -> void:
	if not is_instance_valid(game.player):
		return

	if game.player.malpka_module.is_active():
		GameManager.add_score()
		return

	game.player.activate_malpka()
