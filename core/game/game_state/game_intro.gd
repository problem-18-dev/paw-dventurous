class_name GamePlayIntro
extends GamePlayState


func enter(_data := { }) -> void:
	_introduce_level()


func _introduce_level() -> void:
	game.fade_transition.fade_in()

	if not game.skip_intro:
		await game.level_loader.current_level.start_intro()

	finished.emit(GamePlayPlay)
