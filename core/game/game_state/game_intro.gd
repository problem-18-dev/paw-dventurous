class_name GameIntro
extends GameState


func enter(_data := { }) -> void:
	await _introduce_level()
	_load_player()


func _introduce_level() -> void:
	game.fade_transition.fade_in()

	if game.skip_intro:
		return

	await game.current_level.start_intro()


func _load_player() -> void:
	if game.player:
		game.player.queue_free()
		game.player = null

	var checkpoint_data := game.checkpoint_manager.get_data()
	var spawn_position := checkpoint_data.get_spawn_position() if checkpoint_data \
			else game.current_level.get_initial_spawn_position()

	game.player = Player.spawn(spawn_position)
