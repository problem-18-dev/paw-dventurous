class_name GameFinish
extends GameState

const NO_FADE := false

const CREDITS_UID := "uid://boe0k4iupyv76"
const LEVEL_SUMMARY_UID := "uid://bbosawxjvbqhg"
const LEVEL_SUMMARY_HUD_UID := "uid://dlmvgg0cw8ptb"

var _summary_level: SummaryLevel
var _allow_input := false


func enter(data := { }) -> void:
	var fade_out: bool = data.get("fade", true)
	if fade_out:
		await game.fade_transition.fade_out()

	await _show_summary()
	_show_hud()

	# Only save next level if one exists, otherwise the game is over and we save the last level.
	var level_to_save := game.get_next_level() if game.has_next_level() else game.current_level_id
	_save_persistence(level_to_save)

	game.fade_transition.fade_in()


func _unhandled_input(event: InputEvent) -> void:
	if not _allow_input:
		return

	if event.is_action_pressed(&"jump"):
		_continue()


func _continue() -> void:
	await game.fade_transition.fade_out()

	if game.has_next_level():
		_summary_level.queue_free()
		_summary_level = null

		game.current_level_id = game.get_next_level()
		finished.emit(GamePlaySetup)
		return

	GamePersistenceManager.clear_persistence()
	game.get_tree().change_scene_to_file(CREDITS_UID)


func _show_hud() -> void:
	_load_hud(LEVEL_SUMMARY_HUD_UID)
	var total_crates := game.crates_manager.get_destroyable_crate_count()
	var destroyed_crates := game.crates_manager.get_destroyed_crate_count()
	(game.current_hud as LevelSummaryHUD).set_crate_data(total_crates, destroyed_crates)


func _show_summary() -> void:
	# Deferred load of SummaryLevel
	_summary_level = load(LEVEL_SUMMARY_UID).instantiate()
	_summary_level.ready_to_continue.connect(_on_ready_to_continue, CONNECT_ONE_SHOT)

	game.level_root.add_child.call_deferred(_summary_level)
	await game.get_tree().process_frame

	# Clear any existing playable level.
	if is_instance_valid(game.current_level):
		game.current_level.queue_free()
		game.current_level = null

	if is_instance_valid(game.player):
		game.player.queue_free()
		game.player = null


func _on_ready_to_continue() -> void:
	_allow_input = true
