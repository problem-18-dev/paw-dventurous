class_name GameFinish
extends GameState

const NO_FADE := false

var _summary: SummaryLevel


func enter(data := { }) -> void:
	await _hide_visuals(data.get("fade", true))
	await _show_summary()
	_save_and_remove_player()
	_show_hud()
	game.fade_transition.fade_in()


func _continue() -> void:
	await game.fade_transition.fade_out()

	_summary.queue_free()
	_summary = null

	if game.has_next_level():
		finished.emit(GamePreload)
		return

	game.get_tree().change_scene_to_file(Credits.UID)


func _show_hud() -> void:
	_load_hud(LevelSummaryHUD.UID)
	var total_crates := game.crates_manager.get_destroyable_crate_count()
	var destroyed_crates := game.crates_manager.get_destroyed_crate_count()
	(game.current_hud as LevelSummaryHUD).set_crate_data(total_crates, destroyed_crates)


func _show_summary() -> void:
	await game.level_loader.unload_level()
	_summary = LevelConfig.get_packed_level(LevelConfig.Level.LEVEL_SUMMARY).instantiate()
	game.level_root.add_child(_summary)

	_summary.ready_to_continue.connect(_continue, CONNECT_ONE_SHOT)


func _save_and_remove_player() -> void:
	# Only save next level if one exists, otherwise the game is over and we save the last level.
	var level_to_save := game.get_next_level() \
			if game.has_next_level() else game.get_current_level_id()

	game.persistence_manager.clear_checkpoint()
	_save_claims()
	game.persistence_manager.save_level(level_to_save)
	_save_player()

	if is_instance_valid(game.player):
		game.player.queue_free()
		game.player = null


func _save_player() -> void:
	game.persistence_manager.save_player(
		GameManager.lives,
		GameManager.score,
		game.player.malpka_module.is_active() if is_instance_valid(game.player) else false,
	)


func _hide_visuals(should_fade: bool) -> void:
	if should_fade:
		await game.fade_transition.fade_out()

	game.particles_manager.hide_all()
