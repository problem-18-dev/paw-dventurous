class_name GamePlayDead
extends GamePlayState

const WAIT_TIME := 0.75


func enter(_data := { }) -> void:
	GameManager.take_life()
	game.save_persistence(game.get_current_level_id())
	await _handle_death_async()
	_restart()


func _handle_death_async() -> void:
	_freeze_enemies()
	_freeze_falling_obstacles()
	await game.get_tree().create_timer(WAIT_TIME, false).timeout
	await game.fade_transition.fade_out()


func _restart() -> void:
	game.crates_manager.reset_destroyable_crate_counts()

	await game.level_loader.reload()
	await game.level_loader.level_loaded
	_prepare_level()
	_connect_level_signals()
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
