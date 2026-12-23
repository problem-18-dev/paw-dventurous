class_name GamePreload
extends GameState

const AWAIT_FRAMES := 5

var _preloader: Preload


func enter(_data := { }) -> void:
	await game.level_loader.prepare_loading()
	game.persistence_manager.load_persistence()
	await _warm_up()
	finished.emit(GamePlaySetup)


func _warm_up() -> void:
	_preloader = load(Preload.UID).instantiate()
	game.level_root.add_child(_preloader)
	game.particles_manager.play_all(_preloader.get_warm_up_position())
	await _await_frames_async()
	game.particles_manager.hide_all()
	_preloader.queue_free()
	_preloader = null


func _await_frames_async() -> void:
	for _frame in AWAIT_FRAMES:
		await game.get_tree().process_frame
