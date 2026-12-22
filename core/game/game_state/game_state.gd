class_name GameState
extends State

var game: Game


func set_parent(new_parent: Node) -> void:
	assert(new_parent is Game, "Using GameState but parent isn't Game.")
	game = new_parent


func _load_level(level: LevelConfig.Level) -> void:
	await game.level_loader.load_level(level)
	await game.level_loader.level_loaded


func _load_hud(hud_uid: String) -> void:
	if is_instance_valid(game.current_hud):
		game.current_hud.queue_free()
		game.current_hud = null

	game.current_hud = load(hud_uid).instantiate()
	game.hud_root.add_child(game.current_hud)


func _save_persistence(level: LevelConfig.Level) -> void:
	game.persistence_manager.save_persistence(
		level,
		GameManager.lives,
		GameManager.score,
		game.claim_manager.get_claimed(),
	)
