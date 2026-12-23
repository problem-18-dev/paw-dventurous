class_name GameFinish
extends GameState

const NO_FADE := false

var _summary: SummaryLevel
var _allow_input := false


func _unhandled_input(event: InputEvent) -> void:
	if not _allow_input:
		return

	if event.is_action_pressed(&"jump"):
		_continue()


func enter(data := { }) -> void:
	await _fade(data.get("fade", true))
	await _show_summary()
	_show_hud()

	# Only save next level if one exists, otherwise the game is over and we save the last level.
	var level_to_save := game.get_next_level() \
			if game.has_next_level() else game.get_current_level_id()
	_save_persistence(level_to_save)

	game.fade_transition.fade_in()


func _continue() -> void:
	await game.fade_transition.fade_out()

	_summary.queue_free()
	_summary = null

	if game.has_next_level():
		finished.emit(GamePreload)
		return

	GamePersistenceManager.clear_persistence()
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

	_summary.ready_to_continue.connect(_on_ready_to_continue, CONNECT_ONE_SHOT)

	if is_instance_valid(game.player):
		game.player.queue_free()
		game.player = null


func _fade(should_fade: bool) -> void:
	if not should_fade:
		return

	await game.fade_transition.fade_out()


func _on_ready_to_continue() -> void:
	_allow_input = true
