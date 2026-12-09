class_name GamePlayDead
extends GamePlayState


func enter(_data := { }) -> void:
	GameManager.take_life()
	_save_persistence()
	_restart()


func _save_persistence() -> void:
	game.persistence_manager.save_persistence(
		LevelConfig.Level.LEVEL_ONE,
		GameManager.lives,
		GameManager.points,
	)


func _restart() -> void:
	await game.fade_transition.fade_out()

	game.crates_manager.reset_destroyable_crate_counts()

	await _load_level(LevelConfig.Level.LEVEL_ONE)
	_prepare_level()
	_connect_level_signals()

	game.fade_transition.fade_in()

	finished.emit(GamePlayPlay)
