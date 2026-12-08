class_name GamePlay
extends GameState


func enter(_data := { }) -> void:
	_spawn_player()


func _spawn_player() -> void:
	var player := _load_player()
	player.died.connect(_on_player_died, CONNECT_ONE_SHOT)


func _save() -> void:
	game.persistence_manager.save_persistence(
		LevelConfig.Level.LEVEL_ONE,
		GameManager.lives,
		GameManager.points,
	)


func _reload_level() -> void:
	await _load_level()
	_spawn_player()


func _on_player_died() -> void:
	GameManager.take_life()
	_save()
	_reload_level()
