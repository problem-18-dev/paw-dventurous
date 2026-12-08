class_name GameFinish
extends GameState

const NO_FADE := false

const LEVEL_SUMMARY_UID := "uid://bbosawxjvbqhg"
const LEVEL_SUMMARY_HUD_UID := "uid://dlmvgg0cw8ptb"


func enter(data := { }) -> void:
	var fade_out: bool = data.get("fade", true)

	if fade_out:
		await game.fade_transition.fade_out()

	_show_summary()

	game.fade_transition.fade_in()


func _show_summary() -> void:
	await _load_summary()
	_unload_level()
	_load_hud(LEVEL_SUMMARY_HUD_UID)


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
