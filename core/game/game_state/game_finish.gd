class_name GameFinish
extends GameState

const NO_FADE := false

const LEVEL_SUMMARY_UID := "uid://bbosawxjvbqhg"
const LEVEL_SUMMARY_HUD_UID := "uid://dlmvgg0cw8ptb"


func enter(data := { }) -> void:
	var fade_out: bool = data.get("fade", true)

	if fade_out:
		await game.fade_transition.fade_out()

	await _show_summary()
	_show_hud()

	game.fade_transition.fade_in()


func _show_summary() -> void:
	await _load_summary()
	_unload_level()


func _show_hud() -> void:
	_load_hud(LEVEL_SUMMARY_HUD_UID)
	var total_crates := game.crates_manager.get_destroyable_crate_count()
	var destroyed_crates := game.crates_manager.get_destroyed_crate_count()
	(game.current_hud as LevelSummaryHUD).set_crate_data(total_crates, destroyed_crates)


func _load_summary() -> void:
	var level_summary: Node3D = load(LEVEL_SUMMARY_UID).instantiate()
	game.level_root.add_child.call_deferred(level_summary)
	await game.get_tree().process_frame


func _unload_level() -> void:
	if is_instance_valid(game.current_level):
		game.current_level.queue_free()
		game.current_level = null

	if is_instance_valid(game.player):
		game.player.queue_free()
		game.player = null
