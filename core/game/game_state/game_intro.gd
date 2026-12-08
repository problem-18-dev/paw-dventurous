class_name GameIntro
extends GameState


func enter(_data := { }) -> void:
	await _introduce_level()


func _introduce_level() -> void:
	game.fade_transition.fade_in()

	if not game.skip_intro:
		await game.current_level.start_intro()

	finished.emit(GamePlay)
