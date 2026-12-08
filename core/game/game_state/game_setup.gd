class_name GameSetup
extends GameState


func enter(_data := { }) -> void:
	_load_systems()
	await _load_level()
	_connect_level_signals()
	finished.emit(GameIntro)


func _load_systems() -> void:
	# Load persistence data.
	game.persistence_manager.load_persistence()

	# Reset level data.
	game.checkpoint_manager.clear()
	game.crates_manager.clear()
	var game_persistence := game.persistence_manager.get_persistence()

	# Update GameManager.
	GameManager.set_lives(game_persistence.lives)
	GameManager.set_points(game_persistence.score)


func _connect_level_signals() -> void:
	game.current_level.pickuppable_picked_up.connect(game.pickuppables_manager.handle_pick_up)
	game.current_level.random_crate_rolled.connect(game.crates_manager.mark_crate_rolled)
	game.current_level.checkpoint_reached.connect(game.checkpoint_manager.set_data)
