class_name GamePlaySetup
extends GamePlayState


func enter(_data := { }) -> void:
	_load_hud(HUD.UID)
	_load_systems()
	await _setup_level()
	finished.emit(GamePlayIntro)


func _load_systems() -> void:
	game.checkpoint_manager.clear()
	game.crates_manager.reset_destroyable_crate_counts()

	var persistence := get_persistence()

	# Update GameManager.`
	var lives := persistence.lives
	var score := persistence.score
	GameManager.set_lives(lives)
	GameManager.set_score(score)

	# Update ClaimManager.
	var claimed := persistence.get_claims()
	game.claim_manager.set_claimed(claimed)

	# Update CheckpointManager.
	var checkpoint := persistence.get_checkpoint()
	if checkpoint.is_valid():
		game.checkpoint_manager.set_data(checkpoint)


func _setup_level() -> void:
	var level_to_load: LevelConfig.Level
	var persistence := get_persistence()
	level_to_load = persistence.level if persistence else game.levels[0]

	if game.activate_override:
		level_to_load = game.override_level

	await _load_level(level_to_load)
	_connect_level_signals()
	_prepare_level()
