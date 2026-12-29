class_name GamePlayPlay
extends GamePlayState


func enter(_data := { }) -> void:
	(game.current_hud as HUD).set_skip(false)
	_load_player()


func _load_player() -> void:
	if game.player:
		game.player.queue_free()
		game.player = null

	var checkpoint_data := game.checkpoint_manager.get_data()
	var spawn_position := checkpoint_data.get_spawn_position() if checkpoint_data \
			else game.get_current_level().get_spawn_position()

	game.player = Player.spawn(spawn_position)

	var persistence := get_persistence()

	# Wait one frame, player spawn is deferred.
	if persistence and persistence.malpka:
		await game.get_tree().process_frame
		game.player.activate_malpka()

	if game.get_current_level().reverse_player_movement:
		game.player.reverse_movement()

	game.player.died.connect(_on_player_died, CONNECT_ONE_SHOT)
	game.player.finished.connect(_on_player_finished, CONNECT_ONE_SHOT)


func _on_player_died() -> void:
	finished.emit(GamePlayDead)


func _on_player_finished() -> void:
	finished.emit(GameFinish)
