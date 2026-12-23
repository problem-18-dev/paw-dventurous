class_name MainMenu
extends Control

const UID := "uid://d0b07hmqa1wmt"

@onready var continue_button: Button = %ContinueButton
@onready var new_game_button: Button = %NewGameButton


func _ready() -> void:
	_check_continue()
	_grab_focus()


func _check_continue() -> void:
	var should_continue := GamePersistenceManager.game_persistence_exists()
	continue_button.visible = should_continue
	continue_button.disabled = not should_continue
	continue_button.grab_focus.call_deferred()


func _grab_focus() -> void:
	if continue_button.visible:
		continue_button.grab_focus.call_deferred()
		return

	new_game_button.grab_focus.call_deferred()


func _go_to_game() -> void:
	get_tree().change_scene_to_file(Game.UID)


func _on_continue_button_pressed() -> void:
	_go_to_game()


func _on_new_game_button_pressed() -> void:
	GamePersistenceManager.clear_persistence()
	_go_to_game()
