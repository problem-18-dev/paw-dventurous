class_name GamePlayDead
extends GamePlayState


func enter(_data := { }) -> void:
	GameManager.take_life()
	_save_persistence(game.current_level_id)
	_restart()


func _restart() -> void:
	await game.fade_transition.fade_out()

	game.crates_manager.reset_destroyable_crate_counts()

	await _load_level(game.current_level_id)
	_prepare_level()
	_connect_level_signals()

	game.fade_transition.fade_in()

	finished.emit(GamePlayPlay)
