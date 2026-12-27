class_name GamePlayIntro
extends GamePlayState


func enter(_data := { }) -> void:
	_introduce_level()


func _introduce_level() -> void:
	game.fade_transition.fade_in()

	if not game.skip_intro:
		(game.current_hud as HUD).set_skip(true)
		await game.get_current_level().start_intro_async()

	finished.emit(GamePlayPlay)
