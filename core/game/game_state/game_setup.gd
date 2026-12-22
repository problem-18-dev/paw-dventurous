class_name GamePlaySetup
extends GamePlayState


func enter(_data := { }) -> void:
	await game.level_loader.prepare_loading()

	_load_hud(HUD.UID)
	_load_systems()
	await _setup_level()
	finished.emit(GamePlayIntro)


func _load_systems() -> void:
	# Load persistence data.
	game.persistence_manager.load_persistence()

	game.claim_manager.clear()
	game.checkpoint_manager.clear()
	game.crates_manager.reset_destroyable_crate_counts()

	# Update GameManager.
	var game_persistence := game.persistence_manager.get_persistence()
	var lives := game_persistence.lives if game_persistence else DefaultsConfig.DEFAULT_LIVES
	var score := game_persistence.score if game_persistence else DefaultsConfig.DEFAULT_SCORE
	GameManager.set_lives(lives)
	GameManager.set_score(score)

	if not is_instance_valid(game_persistence):
		return

	# Update ClaimManager.
	var claimed_pickuppables := game_persistence.pickuppables
	var claimed_crates := game_persistence.crates
	game.claim_manager.set_category_claims(claimed_pickuppables, ClaimConfig.Category.PICKUPPABLE)
	game.claim_manager.set_category_claims(claimed_crates, ClaimConfig.Category.CRATE)


func _setup_level() -> void:
	var persistence := game.persistence_manager.get_persistence()
	var level_to_load: LevelConfig.Level
	level_to_load = persistence.level if is_instance_valid(persistence) else game.levels[0]

	if game.activate_override:
		level_to_load = game.override_level

	await _load_level(level_to_load)
	_prepare_level()
	_connect_level_signals()
