class_name GamePlayDead
extends GamePlayState

const WAIT_TIME := 0.75


func enter(_data := { }) -> void:
	GameManager.take_life()

	if GameManager.lives < 0:
		_restart_at_start()
	else:
		_restart_at_checkpoint()


func _handle_death_async() -> void:
	_freeze_enemies()
	_freeze_falling_obstacles()
	await game.get_tree().create_timer(WAIT_TIME, false).timeout
	await game.fade_transition.fade_out()


func _clear_managers() -> void:
	game.claim_manager.clear_for_level(game.get_current_level_id())
	game.crates_manager.reset_destroyable_crate_counts()
	game.checkpoint_manager.clear()
	game.particles_manager.hide_all()


func _save_death() -> void:
	game.persistence_manager.save_player(GameManager.lives, GameManager.score, false)


func _restart_at_start() -> void:
	# Fade out and reset the game manager.
	await _handle_death_async()
	GameManager.reset()

	# Clear managers (and thus current level claims), save claims afterwards.
	_clear_managers()
	_save_claims()
	game.persistence_manager.clear_checkpoint()

	# Save lives, score, and malpka => restart.
	_save_death()
	_restart()


func _restart_at_checkpoint() -> void:
	await _handle_death_async()
	_save_death()
	game.claim_manager.set_claimed(get_persistence().get_claims())
	game.crates_manager.reset_destroyable_crate_counts()

	var claimed := game.claim_manager.get_claimed_for_level(game.get_current_level_id())
	game.crates_manager.set_destroyed_crate_count(claimed.get_crates().size())
	_restart()


func _restart() -> void:
	await game.level_loader.reload()
	await game.level_loader.level_loaded
	_connect_level_signals()
	_prepare_level()
	game.fade_transition.fade_in()

	finished.emit(GamePlayPlay)


func _freeze_enemies() -> void:
	var nodes := game.get_tree().get_nodes_in_group(GroupConfig.ENEMY)

	for node in nodes:
		if node is not Enemy:
			Log.err("Attempting to freeze enemy but is not Enemy.")
			continue

		var enemy := node as Enemy
		enemy.freeze()


func _freeze_falling_obstacles() -> void:
	var obstacle_nodes := game.get_tree().get_nodes_in_group(GroupConfig.FALLING_OBSTACLE)

	for node in obstacle_nodes:
		if node is not FallingObstacle:
			Log.err("Attempting to freeze falling obstacle but is not FallingObstacle.")
			continue

		var obstacle := node as FallingObstacle
		obstacle.stop()
