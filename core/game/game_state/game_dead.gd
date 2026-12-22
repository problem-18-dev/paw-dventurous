class_name GamePlayDead
extends GamePlayState


func enter(_data := { }) -> void:
	GameManager.take_life()
	_save_persistence(game.level_loader.current_level_id)
	_restart()


func _restart() -> void:
	game.crates_manager.reset_destroyable_crate_counts()

	await game.level_loader.reload()
	await game.level_loader.level_loaded
	_prepare_level()
	_connect_level_signals()

	game.fade_transition.fade_in()

	finished.emit(GamePlayPlay)
