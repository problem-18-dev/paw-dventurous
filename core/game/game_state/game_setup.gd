class_name GamePlaySetup
extends GamePlayState


func enter(_data := { }) -> void:
	_load_hud(HUD.UID)
	_load_systems()
	await _setup_level()
	finished.emit(GamePlayIntro)


func _load_systems() -> void:
	game.claim_manager.clear()
	game.checkpoint_manager.clear()
	game.crates_manager.reset_destroyable_crate_counts()

	var persistence := get_persistence()
	if not persistence:
		return

	# Update GameManager.
	var lives := persistence.lives
	var score := persistence.score
	GameManager.set_lives(lives)
	GameManager.set_score(score)

	# Update ClaimManager.
	var claimed_pickuppables := persistence.pickuppables
	var claimed_crates := persistence.crates
	game.claim_manager.set_category_claims(claimed_pickuppables, ClaimConfig.Category.PICKUPPABLE)
	game.claim_manager.set_category_claims(claimed_crates, ClaimConfig.Category.CRATE)


func _setup_level() -> void:
	var level_to_load: LevelConfig.Level
	var persistence := get_persistence()
	level_to_load = persistence.level if persistence else game.levels[0]

	if game.activate_override:
		level_to_load = game.override_level

	await _load_level(level_to_load)
	_prepare_level()
	_connect_level_signals()
