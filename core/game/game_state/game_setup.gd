class_name GamePlaySetup
extends GamePlayState

const HUD_UID := "uid://c5krkfgodfymr"


func enter(_data := { }) -> void:
	_load_hud(HUD_UID)
	_load_systems()
	await _setup_level()
	finished.emit(GamePlayIntro)


func _load_systems() -> void:
	# Load persistence data.
	game.persistence_manager.load_persistence()

	game.checkpoint_manager.clear()
	game.crates_manager.reset_destroyable_crate_counts()
	game.crates_manager.clear_random_crates()

	# Update GameManager.
	var game_persistence := game.persistence_manager.get_persistence()
	GameManager.set_lives(game_persistence.lives)
	GameManager.set_points(game_persistence.score)


func _setup_level() -> void:
	var persistence := game.persistence_manager.get_persistence()
	var level_to_load: LevelConfig.Level
	level_to_load = persistence.level if is_instance_valid(persistence) else game.levels[0]
	await _load_level(level_to_load)
	_prepare_level()
	_connect_level_signals()
