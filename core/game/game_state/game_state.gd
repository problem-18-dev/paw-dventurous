class_name GameState
extends State

var game: Game


func set_parent(new_parent: Node) -> void:
	assert(new_parent is Game, "Using GameState but parent isn't Game.")
	game = new_parent


func _load_level(level: LevelConfig.Level) -> void:
	# Clear current level if exists.
	if is_instance_valid(game.current_level):
		game.current_level.queue_free()
		game.current_level = null
		await game.get_tree().process_frame

	# Load new level.
	game.current_level_id = level
	game.current_level = LevelConfig.get_packed_level(level).instantiate()
	game.level_root.add_child(game.current_level)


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
		GameManager.points,
		game.claim_manager.get_claimed(),
	)
