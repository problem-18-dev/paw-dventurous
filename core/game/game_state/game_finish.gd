class_name GameFinish
extends GameState

const NO_FADE := false

var _allow_input := false


func _unhandled_input(event: InputEvent) -> void:
	if not _allow_input:
		return

	if event.is_action_pressed(&"jump"):
		_continue()


func enter(data := { }) -> void:
	var fade_out: bool = data.get("fade", true)
	if fade_out:
		await game.fade_transition.fade_out()

	await _show_summary()
	_show_hud()

	# Only save next level if one exists, otherwise the game is over and we save the last level.
	var level_to_save := game.get_next_level() \
			if game.has_next_level() else game.level_loader.current_level_id
	_save_persistence(level_to_save)

	game.fade_transition.fade_in()


func _continue() -> void:
	await game.fade_transition.fade_out()

	if game.has_next_level():
		finished.emit(GamePlaySetup)
		return

	GamePersistenceManager.clear_persistence()
	game.get_tree().change_scene_to_file(Credits.UID)


func _show_hud() -> void:
	_load_hud(LevelSummaryHUD.UID)
	var total_crates := game.crates_manager.get_destroyable_crate_count()
	var destroyed_crates := game.crates_manager.get_destroyed_crate_count()
	(game.current_hud as LevelSummaryHUD).set_crate_data(total_crates, destroyed_crates)


func _show_summary() -> void:
	await game.level_loader.prepare_loading()
	await game.level_loader.load_level(LevelConfig.Level.LEVEL_SUMMARY)
	await game.level_loader.level_loaded
	game.level_loader.current_level.ready_to_continue.connect(
		_on_ready_to_continue,
		CONNECT_ONE_SHOT,
	)

	if is_instance_valid(game.player):
		game.player.queue_free()
		game.player = null


func _on_ready_to_continue() -> void:
	_allow_input = true
